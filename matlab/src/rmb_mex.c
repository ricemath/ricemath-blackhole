/* The one MEX gateway of the package ricemath.blackhole: rmb_mex(command, ...).
 * A failure is returned as a struct (status, argument, reason, line, index); the .m files raise it as an error.
 * All text of settings goes to the parser of the C library. */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include "mex.h"
#include "rmb.h"

#ifndef _WIN32
extern char **environ;
#else
#define environ _environ
#endif

static size_t block_size, block_align;

static void block_init(void)
{
    if (block_size == 0) {
        rm_blackhole_settings_size(&block_size);
        rm_blackhole_settings_align(&block_align);
    }
}

/* A copy of the settings bytes with the alignment of the block (mxMalloc memory is freed at the end of the call). */
static void *block_from(const mxArray *a)
{
    block_init();
    if (!mxIsUint8(a) || (size_t)mxGetNumberOfElements(a) != block_size) {
        mexErrMsgIdAndTxt("ricemath:blackhole:BadArgument", "settings is not a settings object");
    }
    char *buf = (char *)mxMalloc(block_size + block_align);
    char *aligned = buf + (block_align - (uintptr_t)buf % block_align) % block_align;
    memcpy(aligned, mxGetData(a), block_size);
    return aligned;
}

static void *block_new(void)
{
    block_init();
    char *buf = (char *)mxMalloc(block_size + block_align);
    return buf + (block_align - (uintptr_t)buf % block_align) % block_align;
}

static mxArray *block_out(const void *b)
{
    mxArray *r = mxCreateNumericMatrix(1, block_size, mxUINT8_CLASS, mxREAL);
    memcpy(mxGetData(r), b, block_size);
    return r;
}

static mxArray *text_out(const uint8_t *p, size_t n)
{
    char *t = (char *)mxMalloc(n + 1);
    if (n > 0 && p != NULL) {
        memcpy(t, p, n);
    }
    t[n] = 0;
    mxArray *r = mxCreateString(t);
    mxFree(t);
    return r;
}

static char *text_in(const mxArray *a)
{
    if (!mxIsChar(a)) {
        mexErrMsgIdAndTxt("ricemath:blackhole:BadArgument", "text expected");
    }
    return mxArrayToString(a);
}

static mxArray *failure(int status, const rm_blackhole_detail *d, int index)
{
    const char *names[] = {"status", "argument", "reason", "line", "index"};
    mxArray *s = mxCreateStructMatrix(1, 1, 5, names);
    mxSetFieldByNumber(s, 0, 0, mxCreateDoubleScalar(status));
    mxSetFieldByNumber(s, 0, 1, text_out(d->argument, d->argument_len));
    mxSetFieldByNumber(s, 0, 2, text_out(d->reason, d->reason_len));
    mxSetFieldByNumber(s, 0, 3, mxCreateDoubleScalar((double)d->line));
    mxSetFieldByNumber(s, 0, 4, mxCreateDoubleScalar(index));
    return s;
}

#define DETAIL(d) rm_blackhole_detail d; memset(&d, 0, sizeof d)
#define BYTES(p) (const uint8_t *)(p), strlen(p)

static const rmb_fn *find(const char *name)
{
    for (int i = 0; i < rmb_table_len; i++) {
        if (strcmp(rmb_table[i].name, name) == 0) {
            return &rmb_table[i];
        }
    }
    mexErrMsgIdAndTxt("ricemath:blackhole:BadArgument", "unknown function %s", name);
    return NULL;
}

static mxArray *warning_text(const rm_blackhole_uncertain *o)
{
    if (o->warning_kind == 0) {
        return mxCreateString("");
    }
    const char *label = o->warning_kind == RM_BLACKHOLE_WARNING_NEAR_LIMIT ? "NEAR_LIMIT: " : "OUTSIDE_CALIBRATION: ";
    size_t ln = strlen(label);
    char *t = (char *)mxMalloc(ln + o->warning_input_len + 1);
    memcpy(t, label, ln);
    if (o->warning_input_len > 0 && o->warning_input) {
        memcpy(t + ln, o->warning_input, o->warning_input_len);
    }
    t[ln + o->warning_input_len] = 0;
    mxArray *r = mxCreateString(t);
    mxFree(t);
    return r;
}

/* call: name, settings, mode, args (cell of double arrays), sds (cell, or empty for the plain form).
 * Output: {value, std_dev, warning} with one entry for each element, or a failure. */
static void do_call(int nlhs, mxArray *plhs[], const mxArray *prhs[])
{
    char *name = text_in(prhs[1]);
    const rmb_fn *f = find(name);
    const void *s = block_from(prhs[2]);
    char *mode = mxIsEmpty(prhs[3]) ? NULL : text_in(prhs[3]);
    int uncertain = !mxIsEmpty(prhs[5]);
    size_t ml = mode ? strlen(mode) : 0;
    (void)nlhs;
    if ((int)mxGetNumberOfElements(prhs[4]) != f->n) {
        mexErrMsgIdAndTxt("ricemath:blackhole:BadArgument", "wrong number of arguments");
    }
    mwSize count = f->n > 0 ? mxGetNumberOfElements(mxGetCell(prhs[4], 0)) : 1;
    for (int k = 0; k < f->n; k++) {
        mwSize len = mxGetNumberOfElements(mxGetCell(prhs[4], k));
        if (len == 0) {
            count = 0;
        } else if (count != 0 && len > count) {
            count = len;
        }
    }
    DETAIL(d);
    mxArray *value = mxCreateDoubleMatrix(1, count, mxREAL);
    mxArray *sd = mxCreateDoubleMatrix(1, uncertain ? count : 0, mxREAL);
    mxArray *warn = mxCreateCellMatrix(1, uncertain ? count : 0);
    for (mwSize i = 0; i < count; i++) {
        int status;
        if (!uncertain) {
            double v[8], out = 0.0;
            for (int k = 0; k < f->n; k++) {
                const mxArray *a = mxGetCell(prhs[4], k);
                v[k] = mxGetPr(a)[i % mxGetNumberOfElements(a)];
            }
            status = f->plain(s, (const uint8_t *)mode, ml, v, &out, &d);
            mxGetPr(value)[i] = out;
        } else {
            rm_blackhole_measured v[8];
            rm_blackhole_uncertain out;
            memset(&out, 0, sizeof out);
            for (int k = 0; k < f->n; k++) {
                const mxArray *a = mxGetCell(prhs[4], k), *e = mxGetCell(prhs[5], k);
                v[k].value = mxGetPr(a)[i % mxGetNumberOfElements(a)];
                v[k].std_dev = mxGetPr(e)[i % mxGetNumberOfElements(e)];
            }
            status = f->u ? f->u(s, (const uint8_t *)mode, ml, v, &out, &d) : RM_BLACKHOLE_UNCERTAIN_UNAVAILABLE;
            mxGetPr(value)[i] = out.value;
            mxGetPr(sd)[i] = out.std_dev;
            mxSetCell(warn, i, warning_text(&out));
        }
        if (status != 0) {
            plhs[0] = failure(status, &d, (int)(i + 1));
            return;
        }
    }
    mxArray *res = mxCreateCellMatrix(1, 3);
    mxSetCell(res, 0, value);
    mxSetCell(res, 1, sd);
    mxSetCell(res, 2, warn);
    plhs[0] = res;
}

/* propagate: name, settings, mode, values, std_devs, correlation (empty for none). Output {value, sd, warning, gradient}. */
static void do_propagate(mxArray *plhs[], const mxArray *prhs[])
{
    char *name = text_in(prhs[1]);
    const rmb_fn *f = find(name);
    const void *s = block_from(prhs[2]);
    char *mode = mxIsEmpty(prhs[3]) ? NULL : text_in(prhs[3]);
    size_t ml = mode ? strlen(mode) : 0;
    DETAIL(d);
    rm_blackhole_uncertain out;
    memset(&out, 0, sizeof out);
    double grad[16];
    if (!f->propagate || (int)mxGetNumberOfElements(prhs[4]) != f->n || (int)mxGetNumberOfElements(prhs[5]) != f->n) {
        mexErrMsgIdAndTxt("ricemath:blackhole:BadArgument", "wrong number of values for %s", name);
    }
    int status = f->propagate(s, (const uint8_t *)mode, ml, mxGetPr(prhs[4]), mxGetPr(prhs[5]),
                              mxIsEmpty(prhs[6]) ? NULL : mxGetPr(prhs[6]), grad, &out, &d);
    if (status != 0) {
        plhs[0] = failure(status, &d, 0);
        return;
    }
    mxArray *res = mxCreateCellMatrix(1, 4);
    mxSetCell(res, 0, mxCreateDoubleScalar(out.value));
    mxSetCell(res, 1, mxCreateDoubleScalar(out.std_dev));
    mxSetCell(res, 2, warning_text(&out));
    mxArray *g = mxCreateDoubleMatrix(1, f->n, mxREAL);
    memcpy(mxGetPr(g), grad, sizeof(double) * (size_t)f->n);
    mxSetCell(res, 3, g);
    plhs[0] = res;
}

static void do_info(mxArray *plhs[])
{
    DETAIL(d);
    size_t count = 0;
    rm_blackhole_settings_info_count(&count);
    mxArray *res = mxCreateCellMatrix(count, 6);
    for (size_t k = 0; k < count; k++) {
        rm_blackhole_info i;
        int status = rm_blackhole_settings_info(k, &i, &d);
        if (status) {
            plhs[0] = failure(status, &d, (int)k);
            return;
        }
        mxSetCell(res, k, text_out(i.key, i.key_len));
        mxSetCell(res, k + count, text_out(i.unit, i.unit_len));
        mxSetCell(res, k + 2 * count, text_out(i.citation, i.citation_len));
        mxSetCell(res, k + 3 * count, text_out(i.locator, i.locator_len));
        mxSetCell(res, k + 4 * count, text_out(i.text, i.text_len));
        mxSetCell(res, k + 5 * count, mxCreateDoubleScalar(i.exact));
    }
    plhs[0] = res;
}

static void do_settings(const char *cmd, mxArray *plhs[], const mxArray *prhs[], int nrhs)
{
    DETAIL(d);
    int status = 0;
    if (strcmp(cmd, "default") == 0) {
        void *b = block_new();
        status = rm_blackhole_settings_default(b, &d);
        plhs[0] = status ? failure(status, &d, 0) : block_out(b);
        return;
    }
    if (strcmp(cmd, "info") == 0) {
        do_info(plhs);
        return;
    }
    if (nrhs < 2) {
        mexErrMsgIdAndTxt("ricemath:blackhole:BadArgument", "settings command %s needs a settings object", cmd);
    }
    void *b = block_from(prhs[1]);
    if (strcmp(cmd, "apply_yaml") == 0 || strcmp(cmd, "apply_env_text") == 0) {
        char *t = text_in(prhs[2]);
        size_t applied = 0;
        status = cmd[6] == 'y' ? rm_blackhole_settings_apply_yaml(b, BYTES(t), &applied, &d)
                               : rm_blackhole_settings_apply_env_text(b, BYTES(t), &applied, &d);
        if (status == 0) {
            mxArray *r = mxCreateCellMatrix(1, 2);
            mxSetCell(r, 0, block_out(b));
            mxSetCell(r, 1, mxCreateDoubleScalar((double)applied));
            plhs[0] = r;
        }
    } else if (strcmp(cmd, "apply_env_var") == 0) {
        char *n = text_in(prhs[2]), *v = text_in(prhs[3]);
        int32_t used = 0;
        status = rm_blackhole_settings_apply_env_var(b, BYTES(n), BYTES(v), &used, &d);
        if (status == 0) {
            plhs[0] = block_out(b);
        }
    } else if (strcmp(cmd, "validate") == 0) {
        status = rm_blackhole_settings_validate(b, &d);
        if (status == 0) {
            plhs[0] = mxCreateLogicalScalar(1);
        }
    } else if (strcmp(cmd, "yaml") == 0) {
        size_t needed = 0;
        status = rm_blackhole_settings_yaml(b, NULL, 0, &needed, &d);
        if (status == 0 || status == RM_BLACKHOLE_BUFFER_TOO_SMALL) {
            uint8_t *buf = (uint8_t *)mxMalloc(needed + 1);
            status = rm_blackhole_settings_yaml(b, buf, needed + 1, &needed, &d);
            if (status == 0) {
                plhs[0] = text_out(buf, needed);
            }
        }
    } else if (strcmp(cmd, "get") == 0) {
        char *k = text_in(prhs[2]);
        rm_blackhole_measured m;
        status = rm_blackhole_settings_get(b, BYTES(k), &m, &d);
        if (status == 0) {
            plhs[0] = mxCreateDoubleMatrix(1, 2, mxREAL);
            mxGetPr(plhs[0])[0] = m.value;
            mxGetPr(plhs[0])[1] = m.std_dev;
        }
    } else if (strcmp(cmd, "set") == 0) {
        char *k = text_in(prhs[2]);
        status = rm_blackhole_settings_set(b, BYTES(k), mxGetScalar(prhs[3]), mxGetScalar(prhs[4]), &d);
        if (status == 0) {
            plhs[0] = block_out(b);
        }
    } else if (strcmp(cmd, "set_fraction") == 0) {
        char *k = text_in(prhs[2]);
        status = rm_blackhole_settings_set_fraction(b, BYTES(k), (int64_t)mxGetScalar(prhs[3]),
                                                    (int64_t)mxGetScalar(prhs[4]), &d);
        if (status == 0) {
            plhs[0] = block_out(b);
        }
    } else if (strcmp(cmd, "set_named") == 0) {
        char *k = text_in(prhs[2]), *n = text_in(prhs[3]);
        status = rm_blackhole_settings_set_named(b, BYTES(k), BYTES(n), &d);
        if (status == 0) {
            plhs[0] = block_out(b);
        }
    } else if (strcmp(cmd, "fingerprint") == 0) {
        uint64_t f = 0;
        char text[24];
        status = rm_blackhole_settings_fingerprint(b, &f, &d);
        snprintf(text, sizeof text, "%016llx", (unsigned long long)f);
        if (status == 0) {
            plhs[0] = mxCreateString(text);
        }
    } else {
        mexErrMsgIdAndTxt("ricemath:blackhole:BadArgument", "unknown command %s", cmd);
    }
    if (status != 0 && !(strcmp(cmd, "yaml") == 0 && plhs[0])) {
        plhs[0] = failure(status, &d, 0);
    }
}

void mexFunction(int nlhs, mxArray *plhs[], int nrhs, const mxArray *prhs[])
{
    (void)nlhs;
    if (nrhs < 1 || !mxIsChar(prhs[0])) {
        mexErrMsgIdAndTxt("ricemath:blackhole:BadArgument", "the first argument is a command");
    }
    char *cmd = mxArrayToString(prhs[0]);
    if (strcmp(cmd, "call") == 0 && nrhs == 6) {
        do_call(nlhs, plhs, prhs);
    } else if (strcmp(cmd, "propagate") == 0 && nrhs == 7) {
        do_propagate(plhs, prhs);
    } else if (strcmp(cmd, "names") == 0) {
        mxArray *r = mxCreateCellMatrix(1, rmb_table_len);
        for (int i = 0; i < rmb_table_len; i++) {
            mxSetCell(r, i, mxCreateString(rmb_table[i].name));
        }
        plhs[0] = r;
    } else if (strcmp(cmd, "environ") == 0) {
        size_t n = 0, plen = strlen("RICEMATH_BLACKHOLE_");
        for (char **e = environ; e && *e; e++) {
            n += strncmp(*e, "RICEMATH_BLACKHOLE_", plen) == 0;
        }
        mxArray *r = mxCreateCellMatrix(1, n);
        size_t k = 0;
        for (char **e = environ; e && *e; e++) {
            if (strncmp(*e, "RICEMATH_BLACKHOLE_", plen) == 0) {
                mxSetCell(r, k++, mxCreateString(*e));
            }
        }
        plhs[0] = r;
    } else {
        do_settings(cmd, plhs, prhs, nrhs);
    }
}
