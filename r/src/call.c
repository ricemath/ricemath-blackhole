/* The .Call routine of the function calls, and the helpers that settings.c shares. */
#include <stdio.h>
#include <string.h>
#include "rmb.h"

static size_t block_size, block_align;

static void block_init(void)
{
    if (block_size == 0) {
        rm_blackhole_settings_size(&block_size);
        rm_blackhole_settings_align(&block_align);
    }
}

void *rmb_settings_block(SEXP raw)
{
    block_init();
    if (TYPEOF(raw) != RAWSXP || (size_t)XLENGTH(raw) != block_size) {
        Rf_error("settings is not a settings object");
    }
    char *buf = R_alloc(block_size + block_align, 1);
    uintptr_t addr = (uintptr_t)buf;
    char *aligned = buf + (block_align - addr % block_align) % block_align;
    memcpy(aligned, RAW(raw), block_size);
    return aligned;
}

SEXP rmb_settings_to_raw(const void *block)
{
    block_init();
    SEXP r = PROTECT(Rf_allocVector(RAWSXP, (R_xlen_t)block_size));
    memcpy(RAW(r), block, block_size);
    UNPROTECT(1);
    return r;
}

void *rmb_settings_new(void)
{
    block_init();
    char *buf = R_alloc(block_size + block_align, 1);
    uintptr_t addr = (uintptr_t)buf;
    return buf + (block_align - addr % block_align) % block_align;
}

static SEXP text_of(const uint8_t *p, size_t n)
{
    return (p != NULL && n > 0) ? Rf_mkCharLenCE((const char *)p, (int)n, CE_UTF8) : R_BlankString;
}

SEXP rmb_failure(int status, const rm_blackhole_detail *d, int index)
{
    static const char *names[] = {"status", "argument", "reason", "line", "index"};
    SEXP out = PROTECT(Rf_allocVector(VECSXP, 5));
    SEXP nm = PROTECT(Rf_allocVector(STRSXP, 5));
    for (int i = 0; i < 5; i++) {
        SET_STRING_ELT(nm, i, Rf_mkChar(names[i]));
    }
    SET_VECTOR_ELT(out, 0, Rf_ScalarInteger(status));
    SET_VECTOR_ELT(out, 1, Rf_ScalarString(text_of(d->argument, d->argument_len)));
    SET_VECTOR_ELT(out, 2, Rf_ScalarString(text_of(d->reason, d->reason_len)));
    SET_VECTOR_ELT(out, 3, Rf_ScalarInteger((int)d->line));
    SET_VECTOR_ELT(out, 4, Rf_ScalarInteger(index));
    Rf_setAttrib(out, R_NamesSymbol, nm);
    Rf_setAttrib(out, R_ClassSymbol, Rf_mkString("rmb_failure"));
    UNPROTECT(2);
    return out;
}

static const rmb_fn *find(const char *name)
{
    for (int i = 0; i < rmb_table_len; i++) {
        if (strcmp(rmb_table[i].name, name) == 0) {
            return &rmb_table[i];
        }
    }
    Rf_error("unknown function %s", name);
    return NULL;
}

SEXP rmb_function_names(void)
{
    SEXP out = PROTECT(Rf_allocVector(STRSXP, rmb_table_len));
    for (int i = 0; i < rmb_table_len; i++) {
        SET_STRING_ELT(out, i, Rf_mkChar(rmb_table[i].name));
    }
    UNPROTECT(1);
    return out;
}

static double at(SEXP v, R_xlen_t i)
{
    return REAL(v)[i % XLENGTH(v)];
}

SEXP rmb_call(SEXP name, SEXP settings, SEXP mode, SEXP args, SEXP sds)
{
    const rmb_fn *f = find(CHAR(STRING_ELT(name, 0)));
    const void *s = rmb_settings_block(settings);
    const uint8_t *m = NULL;
    size_t ml = 0;
    if (f->mode) {
        m = (const uint8_t *)CHAR(STRING_ELT(mode, 0));
        ml = strlen((const char *)m);
    }
    if (XLENGTH(args) != f->n) {
        Rf_error("wrong number of arguments");
    }
    R_xlen_t count = f->n > 0 ? XLENGTH(VECTOR_ELT(args, 0)) : 1;
    for (int k = 0; k < f->n; k++) {
        R_xlen_t len = XLENGTH(VECTOR_ELT(args, k));
        if (len == 0) {
            count = 0;
        } else if (count != 0 && len > count) {
            count = len;
        }
    }
    rm_blackhole_detail d;
    memset(&d, 0, sizeof d);
    int uncertain = !Rf_isNull(sds);
    SEXP value = PROTECT(Rf_allocVector(REALSXP, count));
    SEXP sd = PROTECT(uncertain ? Rf_allocVector(REALSXP, count) : R_NilValue);
    SEXP warn = PROTECT(uncertain ? Rf_allocVector(STRSXP, count) : R_NilValue);
    for (R_xlen_t i = 0; i < count; i++) {
        int status;
        if (!uncertain) {
            double v[8], out = 0.0;
            for (int k = 0; k < f->n; k++) {
                v[k] = at(VECTOR_ELT(args, k), i);
            }
            status = rmb_plain(f, s, m, ml, v, &out, &d);
            REAL(value)[i] = out;
        } else {
            rm_blackhole_measured v[8];
            rm_blackhole_uncertain out;
            memset(&out, 0, sizeof out);
            for (int k = 0; k < f->n; k++) {
                v[k].value = at(VECTOR_ELT(args, k), i);
                v[k].std_dev = at(VECTOR_ELT(sds, k), i);
            }
            status = rmb_u(f, s, m, ml, v, &out, &d);
            REAL(value)[i] = out.value;
            REAL(sd)[i] = out.std_dev;
            if (status == 0 && out.warning_kind != 0) {
                char label[64];
                snprintf(label, sizeof label, "%s: ",
                         out.warning_kind == RM_BLACKHOLE_WARNING_NEAR_LIMIT ? "NEAR_LIMIT" : "OUTSIDE_CALIBRATION");
                size_t total = strlen(label) + out.warning_input_len;
                char *buf = R_alloc(total + 1, 1);
                snprintf(buf, total + 1, "%s%.*s", label, (int)out.warning_input_len,
                         out.warning_input ? (const char *)out.warning_input : "");
                SET_STRING_ELT(warn, i, Rf_mkCharCE(buf, CE_UTF8));
            } else {
                SET_STRING_ELT(warn, i, NA_STRING);
            }
        }
        if (status != 0) {
            UNPROTECT(3);
            return rmb_failure(status, &d, (int)(i + 1));
        }
    }
    if (!uncertain) {
        UNPROTECT(3);
        return value;
    }
    SEXP out = PROTECT(Rf_allocVector(VECSXP, 3));
    SET_VECTOR_ELT(out, 0, value);
    SET_VECTOR_ELT(out, 1, sd);
    SET_VECTOR_ELT(out, 2, warn);
    UNPROTECT(4);
    return out;
}
