/* The XLOPER12 layer: arguments in, results out, the error cells, and the registration records. */
#include <errno.h>
#include <inttypes.h>
#include <limits.h>
#include <math.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include "rmx.h"

#define MAX_TEXT 32767

/* ---- results ---- */
static LPXLOPER12 new_cell(uint32_t type)
{
    LPXLOPER12 x = (LPXLOPER12)calloc(1, sizeof *x);
    if (x != NULL) {
        x->xltype = type | xlbitDLLFree;
    }
    return x;
}

static void set_num(XLOPER12 *x, double v)
{
    x->xltype = xltypeNum;
    x->val.num = v;
}

static void set_str(XLOPER12 *x, const char *utf8)
{
    size_t n = strlen(utf8), len = 0, i = 0;
    XCHAR *s = (XCHAR *)calloc(n + 2, sizeof(XCHAR));
    if (s == NULL) {
        x->xltype = xltypeErr;
        x->val.err = xlerrValue;
        return;
    }
    while (i < n && len < MAX_TEXT) {
        unsigned char c = (unsigned char)utf8[i];
        uint32_t cp = c;
        size_t extra = c >= 0xF0 ? 3 : c >= 0xE0 ? 2 : c >= 0xC0 ? 1 : 0;
        if (extra > 0) {
            cp = c & (0x3Fu >> extra);
            for (size_t k = 1; k <= extra && i + k < n; k++) {
                cp = (cp << 6) | ((unsigned char)utf8[i + k] & 0x3Fu);
            }
        }
        i += extra + 1;
        if (cp >= 0x10000u) {
            s[1 + len++] = (XCHAR)(0xD800u + ((cp - 0x10000u) >> 10));
            s[1 + len++] = (XCHAR)(0xDC00u + ((cp - 0x10000u) & 0x3FFu));
        } else {
            s[1 + len++] = (XCHAR)cp;
        }
    }
    s[0] = (XCHAR)len;
    x->xltype = xltypeStr;
    x->val.str = s;
}

LPXLOPER12 rmx_make_num(double v)
{
    LPXLOPER12 x = new_cell(xltypeNum);
    if (x != NULL) {
        x->val.num = v;
    }
    return x;
}

LPXLOPER12 rmx_make_str(const char *utf8)
{
    LPXLOPER12 x = new_cell(xltypeStr);
    if (x != NULL) {
        set_str(x, utf8);
        x->xltype |= xlbitDLLFree;
    }
    return x;
}

static LPXLOPER12 make_err(int code)
{
    LPXLOPER12 x = new_cell(xltypeErr);
    if (x != NULL) {
        x->val.err = code;
    }
    return x;
}

static LPXLOPER12 make_array(int rows, int cols)
{
    LPXLOPER12 x = new_cell(xltypeMulti);
    if (x != NULL) {
        x->val.array.lparray = (XLOPER12 *)calloc((size_t)rows * (size_t)cols, sizeof(XLOPER12));
        x->val.array.rows = rows;
        x->val.array.columns = cols;
        if (x->val.array.lparray == NULL) {
            free(x);
            return NULL;
        }
    }
    return x;
}

void rmx_xl_free(LPXLOPER12 x)
{
    if (x == NULL) {
        return;
    }
    if ((x->xltype & 0xFFFu) == xltypeStr) {
        free(x->val.str);
    } else if ((x->xltype & 0xFFFu) == xltypeMulti) {
        size_t n = (size_t)x->val.array.rows * (size_t)x->val.array.columns;
        for (size_t i = 0; i < n; i++) {
            if ((x->val.array.lparray[i].xltype & 0xFFFu) == xltypeStr) {
                free(x->val.array.lparray[i].val.str);
            }
        }
        free(x->val.array.lparray);
    }
    free(x);
}

size_t rmx_str_utf8(const XLOPER12 *x, char *buf, size_t cap)
{
    size_t out = 0;
    if ((x->xltype & 0xFFFu) != xltypeStr || cap == 0) {
        return 0;
    }
    size_t n = x->val.str[0];
    for (size_t i = 1; i <= n; i++) {
        uint32_t cp = x->val.str[i];
        if (cp >= 0xD800u && cp < 0xDC00u && i < n) {
            cp = 0x10000u + ((cp - 0xD800u) << 10) + ((uint32_t)x->val.str[++i] - 0xDC00u);
        }
        char tmp[4];
        size_t k = cp < 0x80 ? 1 : cp < 0x800 ? 2 : cp < 0x10000u ? 3 : 4;
        if (k == 1) {
            tmp[0] = (char)cp;
        } else {
            for (size_t j = k - 1; j > 0; j--) {
                tmp[j] = (char)(0x80 | (cp & 0x3F));
                cp >>= 6;
            }
            tmp[0] = (char)((k == 2 ? 0xC0 : k == 3 ? 0xE0 : 0xF0) | cp);
        }
        if (out + k >= cap) {
            break;
        }
        memcpy(buf + out, tmp, k);
        out += k;
    }
    buf[out] = '\0';
    return out;
}

/* ---- errors ---- */
static int xl_code(int status)
{
    return (status == RM_BLACKHOLE_ERROR_OUT_OF_RANGE || status == RM_BLACKHOLE_ERROR_NOT_FINITE ||
            status == RM_BLACKHOLE_CONFIG_OUT_OF_RANGE)
        ? xlerrNum
        : xlerrValue;
}

static LPXLOPER12 fail(const rmx_error *e)
{
    rmx_error_remember(e);
    return make_err(xl_code(e->status));
}

static LPXLOPER12 fail_arg(const char *argument, const char *reason)
{
    rmx_error e;
    rmx_error_set(&e, RM_BLACKHOLE_BAD_ARGUMENT, argument, reason);
    return fail(&e);
}

/* ---- arguments ---- */
static int is_empty(const XLOPER12 *x)
{
    uint32_t t = x == NULL ? xltypeMissing : x->xltype & 0xFFFu;
    return t == xltypeMissing || t == xltypeNil;
}

/* 0: a number in *v; 1: missing; -1: not a number (the error is in *e; an error cell of Excel passes through) */
static int read_num(const XLOPER12 *x, const char *name, double *v, rmx_error *e)
{
    if (is_empty(x)) {
        return 1;
    }
    switch (x->xltype & 0xFFFu) {
    case xltypeNum: *v = x->val.num; return 0;
    case xltypeInt: *v = (double)x->val.w; return 0;
    default:
        rmx_error_set(e, RM_BLACKHOLE_BAD_ARGUMENT, name, "must be a number");
        return -1;
    }
}

static int read_text(const XLOPER12 *x, const char *name, char *buf, size_t cap, rmx_error *e)
{
    if (is_empty(x)) {
        buf[0] = '\0';
        return 1;
    }
    if ((x->xltype & 0xFFFu) != xltypeStr) {
        rmx_error_set(e, RM_BLACKHOLE_BAD_ARGUMENT, name, "must be text");
        return -1;
    }
    rmx_str_utf8(x, buf, cap);
    return 0;
}

/* The settings argument: nothing for the process settings, or the YAML text applied to a copy of them. */
static int settings_of(LPXLOPER12 settings, rmx_block *own, const void **s, rmx_error *e)
{
    char *text = (char *)malloc(MAX_TEXT * 4 + 1);
    int status = 0;
    own->p = own->raw = NULL;
    if (text == NULL) {
        rmx_error_set(e, 2, "", "out of memory");
        return 2;
    }
    int r = read_text(settings, "settings", text, MAX_TEXT * 4 + 1, e);
    if (r < 0) {
        status = RM_BLACKHOLE_BAD_ARGUMENT;
    } else if (r == 1 || text[0] == '\0') {
        *s = rmx_default_settings(e);
        status = *s == NULL ? (e->status ? e->status : 2) : 0;
    } else {
        status = rmx_settings_with_text(own, text, e);
        *s = own->p;
    }
    free(text);
    return status;
}

static int mode_of(const rmx_fn *f, LPXLOPER12 *a, char *mode, size_t cap, rmx_error *e)
{
    if (!f->mode) {
        mode[0] = '\0';
        return 0;
    }
    int r = read_text(a[0], "mode_key", mode, cap, e);
    if (r == 1) {
        rmx_error_set(e, RM_BLACKHOLE_BAD_ARGUMENT, "mode_key", "is missing");
    }
    return r == 0 ? 0 : -1;
}

static int numbers(const rmx_fn *f, LPXLOPER12 *a, double *v, rmx_error *e)
{
    for (int k = 0; k < f->n; k++) {
        const char *name = f->plain_args;
        char arg[64] = "";
        const char *p = name;
        for (int i = 0; i < k + f->mode; i++) {
            p = strchr(p, ',') + 1;
        }
        snprintf(arg, sizeof arg, "%.*s", (int)strcspn(p, ","), p);
        int r = read_num(a[k + f->mode], arg, &v[k], e);
        if (r == 1) {
            rmx_error_set(e, RM_BLACKHOLE_BAD_ARGUMENT, arg, "is missing");
        }
        if (r != 0) {
            return -1;
        }
    }
    return 0;
}

static LPXLOPER12 cell_error_passthrough(LPXLOPER12 *a, int count)
{
    for (int i = 0; i < count; i++) {
        if (a[i] != NULL && (a[i]->xltype & 0xFFFu) == xltypeErr) {
            return make_err(a[i]->val.err);
        }
    }
    return NULL;
}

static void warning_text(const rm_blackhole_uncertain *o, char *buf, size_t cap)
{
    buf[0] = '\0';
    if (o->warning_kind != 0) {
        snprintf(buf, cap, "%s: %.*s",
                 o->warning_kind == RM_BLACKHOLE_WARNING_NEAR_LIMIT ? "NEAR_LIMIT" : "OUTSIDE_CALIBRATION",
                 (int)o->warning_input_len, o->warning_input ? (const char *)o->warning_input : "");
    }
}

LPXLOPER12 rmx_xl_plain(int idx, LPXLOPER12 *a, LPXLOPER12 settings)
{
    const rmx_fn *f = rmx_fn_at(idx);
    rmx_error e;
    rmx_block own;
    char mode[256];
    double v[8], out = 0.0;
    const void *s = NULL;
    rm_blackhole_detail d;
    LPXLOPER12 pass = cell_error_passthrough(a, f->n + f->mode);
    if (pass != NULL) {
        return pass;
    }
    memset(&d, 0, sizeof d);
    own.p = own.raw = NULL;
    if (mode_of(f, a, mode, sizeof mode, &e) != 0 || numbers(f, a, v, &e) != 0) {
        return fail(&e);
    }
    if (f->has_s && settings_of(settings, &own, &s, &e) != 0) {
        return fail(&e);
    }
    int status = rmx_plain(f, s, (const uint8_t *)mode, strlen(mode), v, NULL, NULL, &out, NULL, &d);
    rmx_block_free(&own);
    if (status != 0) {
        rmx_error_from_detail(&e, status, &d);
        return fail(&e);
    }
    return rmx_make_num(out);
}

static LPXLOPER12 uncertain_result(const rm_blackhole_uncertain *o, const double *grad, int ngrad)
{
    LPXLOPER12 r = make_array(1, 3 + ngrad);
    char warn[300];
    if (r == NULL) {
        return fail_arg("result", "out of memory");
    }
    warning_text(o, warn, sizeof warn);
    set_num(&r->val.array.lparray[0], o->value);
    set_num(&r->val.array.lparray[1], o->std_dev);
    set_str(&r->val.array.lparray[2], warn);
    for (int i = 0; i < ngrad; i++) {
        set_num(&r->val.array.lparray[3 + i], grad[i]);
    }
    return r;
}

LPXLOPER12 rmx_xl_u(int idx, LPXLOPER12 *a, LPXLOPER12 *sd, LPXLOPER12 settings)
{
    const rmx_fn *f = rmx_fn_at(idx);
    rmx_error e;
    rmx_block own;
    char mode[256];
    double v[8], sds[8];
    const void *s = NULL;
    rm_blackhole_detail d;
    rm_blackhole_uncertain out;
    LPXLOPER12 pass = cell_error_passthrough(a, f->n + f->mode);
    if (pass == NULL) {
        pass = cell_error_passthrough(sd, f->n);
    }
    if (pass != NULL) {
        return pass;
    }
    memset(&d, 0, sizeof d);
    memset(&out, 0, sizeof out);
    own.p = own.raw = NULL;
    if (mode_of(f, a, mode, sizeof mode, &e) != 0 || numbers(f, a, v, &e) != 0) {
        return fail(&e);
    }
    for (int k = 0; k < f->n; k++) {
        char name[80];
        snprintf(name, sizeof name, "std_dev of input %d", k + 1);
        sds[k] = 0.0;
        if (read_num(sd[k], name, &sds[k], &e) < 0) {
            return fail(&e);
        }
    }
    if (f->u_s && settings_of(settings, &own, &s, &e) != 0) {
        return fail(&e);
    }
    int status = rmx_u(f, s, (const uint8_t *)mode, strlen(mode), v, sds, NULL, &out, NULL, &d);
    if (status != 0) {
        rmx_block_free(&own);
        rmx_error_from_detail(&e, status, &d);
        return fail(&e);
    }
    LPXLOPER12 r = uncertain_result(&out, NULL, 0);
    rmx_block_free(&own);
    return r;
}

/* A range of count numbers (row by row) into out; a single cell is a range of one. */
static int read_range(LPXLOPER12 x, const char *name, double *out, int count, rmx_error *e)
{
    int have = 1;
    const XLOPER12 *cells = x;
    if (x != NULL && (x->xltype & 0xFFFu) == xltypeMulti) {
        have = x->val.array.rows * x->val.array.columns;
        cells = x->val.array.lparray;
    }
    if (is_empty(x) || have != count) {
        rmx_error_set(e, RM_BLACKHOLE_BAD_ARGUMENT, name, "has the wrong number of cells");
        return -1;
    }
    for (int i = 0; i < count; i++) {
        if (read_num(&cells[i], name, &out[i], e) != 0) {
            if (e->status == 0) {
                rmx_error_set(e, RM_BLACKHOLE_BAD_ARGUMENT, name, "must be numbers");
            }
            return -1;
        }
    }
    return 0;
}

LPXLOPER12 rmx_xl_propagate(int idx, LPXLOPER12 mode_key, LPXLOPER12 values, LPXLOPER12 sds, LPXLOPER12 corr,
                            LPXLOPER12 settings)
{
    const rmx_fn *f = rmx_fn_at(idx);
    rmx_error e;
    rmx_block own;
    char mode[256];
    double v[8], sd[8], c[64], grad[8];
    const void *s = NULL;
    rm_blackhole_detail d;
    rm_blackhole_uncertain out;
    LPXLOPER12 first[1] = {mode_key};
    memset(&d, 0, sizeof d);
    memset(&out, 0, sizeof out);
    own.p = own.raw = NULL;
    if (mode_of(f, first, mode, sizeof mode, &e) != 0 || read_range(values, "values", v, f->n, &e) != 0 ||
        read_range(sds, "std_devs", sd, f->n, &e) != 0) {
        return fail(&e);
    }
    int with_corr = !is_empty(corr);
    if (with_corr && read_range(corr, "correlation", c, f->n * f->n, &e) != 0) {
        return fail(&e);
    }
    if (f->p_s && settings_of(settings, &own, &s, &e) != 0) {
        return fail(&e);
    }
    int status = rmx_prop(f, s, (const uint8_t *)mode, strlen(mode), v, sd, with_corr ? c : NULL, &out, grad, &d);
    if (status != 0) {
        rmx_block_free(&own);
        rmx_error_from_detail(&e, status, &d);
        return fail(&e);
    }
    LPXLOPER12 r = uncertain_result(&out, grad, f->n);
    rmx_block_free(&own);
    return r;
}

/* Batch calls use the scalar dispatch so each range element has identical settings and errors. */
LPXLOPER12 rmx_xl_batch(int idx, LPXLOPER12 *a, LPXLOPER12 settings)
{
    const rmx_fn *f = rmx_fn_at(idx);
    int rows = 1, cols = 1;
    if (a[0] != NULL && (a[0]->xltype & 0xFFFu) == xltypeMulti) {
        rows = a[0]->val.array.rows;
        cols = a[0]->val.array.columns;
    }
    if (rows <= 0 || cols <= 0 || rows > INT_MAX / cols) {
        return fail_arg("range", "has invalid dimensions");
    }
    for (int k = 0; k < f->n; k++) {
        int multi = a[k] != NULL && (a[k]->xltype & 0xFFFu) == xltypeMulti;
        if (is_empty(a[k]) || (multi && (a[k]->val.array.rows != rows || a[k]->val.array.columns != cols)) ||
            (!multi && rows * cols != 1) || (multi && a[k]->val.array.lparray == NULL)) {
            return fail_arg("range", "inputs must have the same nonempty shape");
        }
    }
    LPXLOPER12 result = make_array(rows, cols);
    if (result == NULL) {
        return fail_arg("result", "out of memory");
    }
    for (int i = 0; i < rows * cols; i++) {
        LPXLOPER12 cells[8];
        for (int k = 0; k < f->n; k++) {
            cells[k] = (a[k]->xltype & 0xFFFu) == xltypeMulti ? &a[k]->val.array.lparray[i] : a[k];
        }
        LPXLOPER12 value = rmx_xl_plain(idx, cells, settings);
        if (value == NULL || (value->xltype & 0xFFFu) != xltypeNum) {
            rmx_xl_free(result);
            return value;
        }
        set_num(&result->val.array.lparray[i], value->val.num);
        rmx_xl_free(value);
    }
    return result;
}

/* ---- settings functions ---- */
static LPXLOPER12 text_result(char *text, rmx_error *e)
{
    if (text == NULL) {
        return fail(e);
    }
    LPXLOPER12 r = rmx_make_str(text);
    if (strlen(text) > MAX_TEXT) {
        rmx_error_set(e, RM_BLACKHOLE_BAD_ARGUMENT, "result", "the text is longer than a cell can hold");
        rmx_xl_free(r);
        r = fail(e);
    }
    free(text);
    return r;
}

LPXLOPER12 rmx_xl_settings(LPXLOPER12 settings)
{
    rmx_error e;
    rmx_block own;
    const void *s = NULL;
    if (settings_of(settings, &own, &s, &e) != 0) {
        return fail(&e);
    }
    char *text = rmx_settings_text(s, &e);
    rmx_block_free(&own);
    return text_result(text, &e);
}

static LPXLOPER12 block_text(rmx_block *b, int status, rmx_error *e)
{
    if (status != 0) {
        rmx_block_free(b);
        return fail(e);
    }
    char *text = rmx_settings_text(b->p, e);
    rmx_block_free(b);
    return text_result(text, e);
}

LPXLOPER12 rmx_xl_settings_from_file(LPXLOPER12 path)
{
    rmx_error e;
    rmx_block b;
    char p[1024];
    if (read_text(path, "path", p, sizeof p, &e) != 0) {
        if (e.status == 0) {
            rmx_error_set(&e, RM_BLACKHOLE_BAD_ARGUMENT, "path", "is missing");
        }
        return fail(&e);
    }
    int status = rmx_block_new(&b, &e);
    if (status == 0) {
        status = rmx_apply_file(&b, p, &e);
    }
    return block_text(&b, status, &e);
}

LPXLOPER12 rmx_xl_settings_from_env(void)
{
    rmx_error e;
    rmx_block b;
    int status = rmx_block_new(&b, &e);
    if (status == 0) {
        status = rmx_apply_environment(&b, &e);
    }
    return block_text(&b, status, &e);
}

LPXLOPER12 rmx_xl_set_default(LPXLOPER12 settings)
{
    rmx_error e;
    char *text = (char *)malloc(MAX_TEXT * 4 + 1);
    if (text == NULL) {
        return fail_arg("settings", "out of memory");
    }
    int r = read_text(settings, "settings", text, MAX_TEXT * 4 + 1, &e);
    if (r < 0 || rmx_default_set(text, &e) != 0) {
        free(text);
        return fail(&e);
    }
    free(text);
    return rmx_xl_settings(NULL);
}

LPXLOPER12 rmx_xl_settings_get(LPXLOPER12 key, LPXLOPER12 settings)
{
    rmx_error e;
    rmx_block own;
    char k[200];
    const void *s = NULL;
    rm_blackhole_detail d;
    rm_blackhole_measured m;
    memset(&d, 0, sizeof d);
    if (read_text(key, "key", k, sizeof k, &e) != 0) {
        if (e.status == 0) {
            rmx_error_set(&e, RM_BLACKHOLE_BAD_ARGUMENT, "key", "is missing");
        }
        return fail(&e);
    }
    if (settings_of(settings, &own, &s, &e) != 0) {
        return fail(&e);
    }
    int status = rm_blackhole_settings_get(s, (const uint8_t *)k, strlen(k), &m, &d);
    rmx_block_free(&own);
    if (status != 0) {
        rmx_error_from_detail(&e, status, &d);
        return fail(&e);
    }
    return rmx_make_num(m.value);
}

/* Accept exact 64-bit fraction integers as text; numeric cells must be exact integers. */
static int read_integer(LPXLOPER12 x, const char *name, int64_t *out, rmx_error *e)
{
    if (x != NULL && (x->xltype & 0xFFFu) == xltypeStr) {
        char buf[80], *end;
        if (x->val.str[0] >= sizeof buf || read_text(x, name, buf, sizeof buf, e) != 0) {
            rmx_error_set(e, RM_BLACKHOLE_BAD_ARGUMENT, name, "must be an integer in text");
            return -1;
        }
        errno = 0;
        intmax_t value = strtoimax(buf, &end, 10);
        if (errno == 0 && end != buf && *end == '\0' && value >= INT64_MIN && value <= INT64_MAX) {
            *out = (int64_t)value;
            return 0;
        }
    } else {
        double value;
        if (read_num(x, name, &value, e) == 0 && isfinite(value) &&
            fabs(value) <= 9007199254740991.0 && trunc(value) == value) {
            *out = (int64_t)value;
            return 0;
        }
    }
    rmx_error_set(e, RM_BLACKHOLE_BAD_ARGUMENT, name, "must be an exact signed 64-bit integer; use text for large integers");
    return -1;
}

LPXLOPER12 rmx_xl_settings_update(int form, LPXLOPER12 key, LPXLOPER12 value, LPXLOPER12 extra, LPXLOPER12 settings)
{
    rmx_error e = {0};
    rmx_block own;
    const void *s = NULL;
    char k[200], named[200];
    double v, sd = 0;
    int64_t num, den;
    rm_blackhole_detail d = {0};
    if (read_text(key, "key", k, sizeof k, &e) != 0) {
        return fail_arg("key", "must be nonempty text");
    }
    if (settings_of(settings, &own, &s, &e) != 0) {
        return fail(&e);
    }
    if (own.p == NULL && rmx_settings_with_text(&own, "", &e) != 0) {
        return fail(&e);
    }
    int status = RM_BLACKHOLE_BAD_ARGUMENT;
    if (form == 0) {
        if (read_num(value, "value", &v, &e) == 0 && read_num(extra, "std_dev", &sd, &e) >= 0) {
            status = rm_blackhole_settings_set(own.p, (const uint8_t *)k, strlen(k), v, sd, &d);
        }
    } else if (form == 1) {
        if (read_integer(value, "num", &num, &e) == 0 && read_integer(extra, "den", &den, &e) == 0) {
            status = rm_blackhole_settings_set_fraction(own.p, (const uint8_t *)k, strlen(k), num, den, &d);
        }
    } else if (read_text(value, "set_key", named, sizeof named, &e) == 0) {
        status = rm_blackhole_settings_set_named(own.p, (const uint8_t *)k, strlen(k), (const uint8_t *)named, strlen(named), &d);
    }
    if (status != 0) {
        if (e.status == 0 && d.kind == 0) {
            rmx_error_set(&e, status, "value", "is missing");
        } else if (e.status == 0) {
            rmx_error_from_detail(&e, status, &d);
        }
        return block_text(&own, status, &e);
    }
    return block_text(&own, 0, &e);
}

LPXLOPER12 rmx_xl_settings_check(LPXLOPER12 settings, int fingerprint)
{
    rmx_error e;
    rmx_block own;
    const void *s = NULL;
    rm_blackhole_detail d = {0};
    uint64_t hash = 0;
    if (settings_of(settings, &own, &s, &e) != 0) {
        return fail(&e);
    }
    int status = fingerprint ? rm_blackhole_settings_fingerprint(s, &hash, &d) : rm_blackhole_settings_validate(s, &d);
    rmx_block_free(&own);
    if (status != 0) {
        rmx_error_from_detail(&e, status, &d);
        return fail(&e);
    }
    if (fingerprint) {
        char text[32];
        snprintf(text, sizeof text, "%" PRIu64, hash);
        return rmx_make_str(text);
    }
    return rmx_make_num(1);
}

LPXLOPER12 rmx_xl_describe(LPXLOPER12 settings)
{
    rmx_error e;
    rmx_block own;
    const void *s = NULL;
    rm_blackhole_detail d;
    size_t count = 0;
    memset(&d, 0, sizeof d);
    if (settings_of(settings, &own, &s, &e) != 0) {
        return fail(&e);
    }
    rm_blackhole_settings_info_count(&count);
    LPXLOPER12 r = make_array((int)count + 1, 7);
    if (r == NULL) {
        rmx_block_free(&own);
        return fail_arg("result", "out of memory");
    }
    static const char *head[7] = {"key", "value", "std_dev", "unit", "citation", "locator", "text"};
    for (int c = 0; c < 7; c++) {
        set_str(&r->val.array.lparray[c], head[c]);
    }
    for (size_t k = 0; k < count; k++) {
        rm_blackhole_info info;
        rm_blackhole_measured m;
        XLOPER12 *row = &r->val.array.lparray[(k + 1) * 7];
        char buf[1024];
        if (rm_blackhole_settings_info(k, &info, &d) != 0) {
            continue;
        }
#define PUT(col, p, n) do { size_t len_ = (n) < sizeof buf - 1 ? (n) : sizeof buf - 1; memcpy(buf, (p), len_); buf[len_] = '\0'; set_str(&row[col], buf); } while (0)
        PUT(0, info.key, info.key_len);
        PUT(3, info.unit, info.unit_len);
        PUT(4, info.citation, info.citation_len);
        PUT(5, info.locator, info.locator_len);
        PUT(6, info.text, info.text_len);
        if (rm_blackhole_settings_get(s, info.key, info.key_len, &m, &d) == 0) {
            set_num(&row[1], m.value);
            set_num(&row[2], m.std_dev);
        } else {
            row[1].xltype = row[2].xltype = xltypeErr;
            row[1].val.err = row[2].val.err = xlerrNA;
        }
    }
    rmx_block_free(&own);
    return r;
}

LPXLOPER12 rmx_xl_last_error(void)
{
    const rmx_error *e = rmx_error_last();
    char text[400];
    if (e->status == 0) {
        text[0] = '\0';
    } else {
        snprintf(text, sizeof text, "%s: %s (argument %s)", e->kind, e->reason, e->argument);
    }
    return rmx_make_str(text);
}

/* ---- registration ---- */
static const char *const settings_udfs[][3] = {
#include "../generated/batch_registration.h"
    {"rmx_settings_set", "BLACKHOLE_SETTINGS_SET", "key,value,std_dev,settings"},
    {"rmx_settings_set_fraction", "BLACKHOLE_SETTINGS_SET_FRACTION", "key,num,den,settings"},
    {"rmx_settings_set_named", "BLACKHOLE_SETTINGS_SET_NAMED", "key,set_key,settings"},
    {"rmx_settings_validate", "BLACKHOLE_SETTINGS_VALIDATE", "settings"},
    {"rmx_settings_fingerprint", "BLACKHOLE_SETTINGS_FINGERPRINT", "settings"},
    {"rmx_settings", "BLACKHOLE_SETTINGS", "settings"},
    {"rmx_settings_from_file", "BLACKHOLE_SETTINGS_FROM_FILE", "path"},
    {"rmx_settings_from_env", "BLACKHOLE_SETTINGS_FROM_ENV", ""},
    {"rmx_set_default", "BLACKHOLE_SET_DEFAULT", "settings"},
    {"rmx_settings_get", "BLACKHOLE_SETTINGS_GET", "key,settings"},
    {"rmx_settings_describe", "BLACKHOLE_SETTINGS_DESCRIBE", "settings"},
    {"rmx_last_error", "BLACKHOLE_LAST_ERROR", ""},
};
#define SETTINGS_UDFS ((int)(sizeof settings_udfs / sizeof settings_udfs[0]))

int rmx_reg_count(void)
{
    return 3 * RMX_COUNT + SETTINGS_UDFS;
}

int rmx_reg_get(int i, rmx_reg *r)
{
    const char *sym, *args, *suffix = "";
    char upper[96];
    if (i < 0 || i >= rmx_reg_count()) {
        return -1;
    }
    memset(r, 0, sizeof *r);
    if (i >= 3 * RMX_COUNT) {
        sym = settings_udfs[i - 3 * RMX_COUNT][0];
        args = settings_udfs[i - 3 * RMX_COUNT][2];
        snprintf(r->excel_name, sizeof r->excel_name, "%s", settings_udfs[i - 3 * RMX_COUNT][1]);
        snprintf(r->symbol, sizeof r->symbol, "%s", sym);
    } else {
        const rmx_fn *f = rmx_fn_at(i % RMX_COUNT);
        int form = i / RMX_COUNT;
        suffix = form == 0 ? "" : form == 1 ? "_u" : "_p";
        args = form == 0 ? f->plain_args : form == 1 ? f->u_args : f->prop_args;
        snprintf(r->symbol, sizeof r->symbol, "rmx_%s%s", f->name, suffix);
        snprintf(upper, sizeof upper, "%s", f->name);
        for (char *p = upper; *p; p++) {
            *p = (char)((*p >= 'a' && *p <= 'z') ? *p - 32 : *p);
        }
        snprintf(r->excel_name, sizeof r->excel_name, "BLACKHOLE_%s%s", upper, form == 0 ? "" : form == 1 ? "_U" : "_PROPAGATE");
    }
    snprintf(r->args_text, sizeof r->args_text, "%s", args);
    r->nargs = args[0] ? 1 : 0;
    for (const char *p = args; *p; p++) {
        r->nargs += *p == ',';
    }
    memset(r->type_text, 'Q', (size_t)r->nargs + 1);
    r->type_text[r->nargs + 1] = '\0';
    return 0;
}
