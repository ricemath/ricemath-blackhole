/* The settings routines: every call works on a copy of the raw vector; the C library parses all text. */
#include <stdio.h>
#include <string.h>
#include "rmb.h"

#define DETAIL(d) rm_blackhole_detail d; memset(&d, 0, sizeof d)
#define BYTES(x) ((const uint8_t *)CHAR(STRING_ELT((x), 0))), strlen(CHAR(STRING_ELT((x), 0)))

SEXP rmb_settings_default(void)
{
    DETAIL(d);
    void *b = rmb_settings_new();
    int status = rm_blackhole_settings_default(b, &d);
    return status ? rmb_failure(status, &d, 0) : rmb_settings_to_raw(b);
}

static SEXP pair(SEXP settings_raw, const void *block, SEXP second, const char *second_name)
{
    (void)settings_raw;
    SEXP out = PROTECT(Rf_allocVector(VECSXP, 2));
    SEXP nm = PROTECT(Rf_allocVector(STRSXP, 2));
    SET_STRING_ELT(nm, 0, Rf_mkChar("settings"));
    SET_STRING_ELT(nm, 1, Rf_mkChar(second_name));
    SET_VECTOR_ELT(out, 0, rmb_settings_to_raw(block));
    SET_VECTOR_ELT(out, 1, second);
    Rf_setAttrib(out, R_NamesSymbol, nm);
    UNPROTECT(2);
    return out;
}

SEXP rmb_settings_apply(SEXP settings, SEXP text, SEXP form)
{
    DETAIL(d);
    void *b = rmb_settings_block(settings);
    size_t applied = 0;
    int status = Rf_asInteger(form) == 0
        ? rm_blackhole_settings_apply_yaml(b, BYTES(text), &applied, &d)
        : rm_blackhole_settings_apply_env_text(b, BYTES(text), &applied, &d);
    return status ? rmb_failure(status, &d, 0) : pair(settings, b, Rf_ScalarInteger((int)applied), "applied");
}

SEXP rmb_settings_apply_env_var(SEXP settings, SEXP name, SEXP value)
{
    DETAIL(d);
    void *b = rmb_settings_block(settings);
    int32_t used = 0;
    int status = rm_blackhole_settings_apply_env_var(b, BYTES(name), BYTES(value), &used, &d);
    return status ? rmb_failure(status, &d, 0) : pair(settings, b, Rf_ScalarInteger(used), "used");
}

SEXP rmb_settings_yaml(SEXP settings)
{
    DETAIL(d);
    void *b = rmb_settings_block(settings);
    size_t needed = 0;
    int status = rm_blackhole_settings_yaml(b, NULL, 0, &needed, &d);
    if (status != 0 && status != RM_BLACKHOLE_BUFFER_TOO_SMALL) {
        return rmb_failure(status, &d, 0);
    }
    uint8_t *buf = (uint8_t *)R_alloc(needed + 1, 1);
    status = rm_blackhole_settings_yaml(b, buf, needed + 1, &needed, &d);
    return status ? rmb_failure(status, &d, 0) : Rf_ScalarString(Rf_mkCharLenCE((const char *)buf, (int)needed, CE_UTF8));
}

SEXP rmb_settings_get(SEXP settings, SEXP key)
{
    DETAIL(d);
    rm_blackhole_measured m;
    int status = rm_blackhole_settings_get(rmb_settings_block(settings), BYTES(key), &m, &d);
    if (status) {
        return rmb_failure(status, &d, 0);
    }
    SEXP out = PROTECT(Rf_allocVector(REALSXP, 2));
    REAL(out)[0] = m.value;
    REAL(out)[1] = m.std_dev;
    UNPROTECT(1);
    return out;
}

SEXP rmb_settings_set(SEXP settings, SEXP key, SEXP value, SEXP std_dev)
{
    DETAIL(d);
    void *b = rmb_settings_block(settings);
    int status = rm_blackhole_settings_set(b, BYTES(key), Rf_asReal(value), Rf_asReal(std_dev), &d);
    return status ? rmb_failure(status, &d, 0) : rmb_settings_to_raw(b);
}

SEXP rmb_settings_set_fraction(SEXP settings, SEXP key, SEXP num, SEXP den)
{
    DETAIL(d);
    void *b = rmb_settings_block(settings);
    int status = rm_blackhole_settings_set_fraction(b, BYTES(key), (int64_t)Rf_asReal(num), (int64_t)Rf_asReal(den), &d);
    return status ? rmb_failure(status, &d, 0) : rmb_settings_to_raw(b);
}

SEXP rmb_settings_set_named(SEXP settings, SEXP key, SEXP set_key)
{
    DETAIL(d);
    void *b = rmb_settings_block(settings);
    int status = rm_blackhole_settings_set_named(b, BYTES(key), BYTES(set_key), &d);
    return status ? rmb_failure(status, &d, 0) : rmb_settings_to_raw(b);
}

SEXP rmb_settings_fingerprint(SEXP settings)
{
    DETAIL(d);
    uint64_t f = 0;
    int status = rm_blackhole_settings_fingerprint(rmb_settings_block(settings), &f, &d);
    if (status) {
        return rmb_failure(status, &d, 0);
    }
    char text[24];
    snprintf(text, sizeof text, "%016llx", (unsigned long long)f);
    return Rf_mkString(text);
}

static SEXP column(SEXP out, int i, const char *name, size_t count)
{
    SEXP v = Rf_allocVector(i == 5 ? INTSXP : STRSXP, (R_xlen_t)count);
    SET_VECTOR_ELT(out, i, v);
    SET_STRING_ELT(Rf_getAttrib(out, R_NamesSymbol), i, Rf_mkChar(name));
    return v;
}

SEXP rmb_settings_info(void)
{
    DETAIL(d);
    size_t count = 0;
    rm_blackhole_settings_info_count(&count);
    SEXP out = PROTECT(Rf_allocVector(VECSXP, 6));
    Rf_setAttrib(out, R_NamesSymbol, Rf_allocVector(STRSXP, 6));
    SEXP cols[6];
    const char *names[] = {"key", "unit", "citation", "locator", "text", "exact"};
    for (int i = 0; i < 6; i++) {
        cols[i] = column(out, i, names[i], count);
    }
    for (size_t k = 0; k < count; k++) {
        rm_blackhole_info info;
        int status = rm_blackhole_settings_info(k, &info, &d);
        if (status) {
            UNPROTECT(1);
            return rmb_failure(status, &d, (int)k);
        }
#define PUT(col, p, n) SET_STRING_ELT(cols[col], (R_xlen_t)k, Rf_mkCharLenCE((const char *)(p), (int)(n), CE_UTF8))
        PUT(0, info.key, info.key_len);
        PUT(1, info.unit, info.unit_len);
        PUT(2, info.citation, info.citation_len);
        PUT(3, info.locator, info.locator_len);
        PUT(4, info.text, info.text_len);
        INTEGER(cols[5])[k] = info.exact;
    }
    UNPROTECT(1);
    return out;
}

SEXP rmb_settings_validate(SEXP settings)
{
    DETAIL(d);
    int status = rm_blackhole_settings_validate(rmb_settings_block(settings), &d);
    return status ? rmb_failure(status, &d, 0) : Rf_ScalarLogical(1);
}
