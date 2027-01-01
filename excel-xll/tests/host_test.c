/* Host test program of the Excel add-in. It runs the same C code as the add-in (the XLOPER12 layer and the
 * generated table), without Excel. Usage: host_test <repository root>   (all checks)
 *                                          host_test example            (prints the output of README.md) */
#include <dirent.h>
#include <inttypes.h>
#include <math.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include "rmx.h"

static int failures;
#define CHECK(cond, ...) do { if (!(cond)) { failures++; printf("FAIL %s:%d: ", __FILE__, __LINE__); printf(__VA_ARGS__); printf("\n"); } } while (0)

static int find(const char *name)
{
    for (int i = 0; i < RMX_COUNT; i++) {
        if (strcmp(rmx_fn_at(i)->name, name) == 0) {
            return i;
        }
    }
    return -1;
}

static void settings_arg(LPXLOPER12 *s, const char *text)
{
    *s = text ? rmx_make_str(text) : NULL;
}

/* A plain call with numbers (and a mode key first when the function has one). */
static LPXLOPER12 call(int idx, const char *mode, const double *x, const char *settings)
{
    const rmx_fn *f = rmx_fn_at(idx);
    LPXLOPER12 a[9], s;
    int k = 0;
    if (f->mode) {
        a[k++] = rmx_make_str(mode ? mode : "");
    }
    for (int i = 0; i < f->n; i++) {
        a[k++] = rmx_make_num(x[i]);
    }
    settings_arg(&s, settings);
    LPXLOPER12 r = rmx_xl_plain(idx, a, s);
    for (int i = 0; i < k; i++) {
        rmx_xl_free(a[i]);
    }
    rmx_xl_free(s);
    return r;
}

static LPXLOPER12 call_u(int idx, const char *mode, const double *x, const double *sd, const char *settings)
{
    const rmx_fn *f = rmx_fn_at(idx);
    LPXLOPER12 a[9], d[8], s;
    int k = 0;
    if (f->mode) {
        a[k++] = rmx_make_str(mode ? mode : "");
    }
    for (int i = 0; i < f->n; i++) {
        a[k++] = rmx_make_num(x[i]);
        d[i] = rmx_make_num(sd[i]);
    }
    settings_arg(&s, settings);
    LPXLOPER12 r = rmx_xl_u(idx, a, d, s);
    for (int i = 0; i < k; i++) {
        rmx_xl_free(a[i]);
    }
    for (int i = 0; i < f->n; i++) {
        rmx_xl_free(d[i]);
    }
    rmx_xl_free(s);
    return r;
}

static LPXLOPER12 range(const double *v, int n)
{
    LPXLOPER12 r = rmx_make_num(0);
    free(r->val.array.lparray);
    r->xltype = xltypeMulti | xlbitDLLFree;
    r->val.array.lparray = (XLOPER12 *)calloc((size_t)n, sizeof(XLOPER12));
    r->val.array.rows = 1;
    r->val.array.columns = n;
    for (int i = 0; i < n; i++) {
        r->val.array.lparray[i].xltype = xltypeNum;
        r->val.array.lparray[i].val.num = v[i];
    }
    return r;
}

static LPXLOPER12 call_p(int idx, const char *mode, const double *x, const double *sd, const double *corr)
{
    const rmx_fn *f = rmx_fn_at(idx);
    LPXLOPER12 m = f->mode ? rmx_make_str(mode) : NULL, v = range(x, f->n), s = range(sd, f->n);
    LPXLOPER12 c = corr ? range(corr, f->n * f->n) : NULL;
    LPXLOPER12 r = rmx_xl_propagate(idx, m, v, s, c, NULL);
    rmx_xl_free(m);
    rmx_xl_free(v);
    rmx_xl_free(s);
    rmx_xl_free(c);
    return r;
}

static int is_err(const XLOPER12 *x, int code)
{
    return x != NULL && (x->xltype & 0xFFFu) == xltypeErr && (code < 0 || x->val.err == code);
}

static double num(const XLOPER12 *x)
{
    return (x->xltype & 0xFFFu) == xltypeNum ? x->val.num : NAN;
}

static int close_to(double got, double want, double tol)
{
    return fabs(got - want) <= tol * fabs(want) + 1e-12;
}

/* ---- the lines of a text file ---- */
static char *read_file(const char *root, const char *rel)
{
    char path[1024];
    snprintf(path, sizeof path, "%s/%s", root, rel);
    FILE *f = fopen(path, "rb");
    if (f == NULL) {
        return NULL;
    }
    fseek(f, 0, SEEK_END);
    long n = ftell(f);
    fseek(f, 0, SEEK_SET);
    char *buf = (char *)malloc((size_t)n + 1);
    size_t got = fread(buf, 1, (size_t)n, f);
    buf[got] = '\0';
    fclose(f);
    return buf;
}

static int split(char *line, char sep, char **cells, int max)
{
    int n = 0;
    cells[n++] = line;
    for (char *p = line; *p && n < max; p++) {
        if (*p == sep) {
            *p = '\0';
            cells[n++] = p + 1;
        }
    }
    return n;
}

/* The next line of a text, ended with a zero; no hidden state. */
static char *next_line(char **rest)
{
    char *line = *rest;
    if (line == NULL || *line == '\0') {
        return NULL;
    }
    char *nl = strchr(line, '\n');
    *rest = nl ? nl + 1 : line + strlen(line);
    if (nl) {
        *nl = '\0';
    }
    return line;
}

static void unescape(char *s)
{
    char *w = s;
    for (char *r = s; *r; r++) {
        if (r[0] == '\\' && (r[1] == 'n' || r[1] == 'r' || r[1] == 't')) {
            *w++ = r[1] == 'n' ? '\n' : r[1] == 'r' ? '\r' : '\t';
            r++;
        } else {
            *w++ = *r;
        }
    }
    *w = '\0';
}

/* ---- replay of the reference files ---- */
static const char *const modules[] = {"kerr", "accretion", "winds", "subgrid", "tde", "binary", "gw", "remnant", "orbit"};

static int lookup(const char *stem, const char *id)
{
    char name[160];
    snprintf(name, sizeof name, "%s_%s", stem, id);
    int idx = find(name);
    for (size_t m = 0; idx < 0 && m < sizeof modules / sizeof *modules; m++) {
        snprintf(name, sizeof name, "%s_%s", modules[m], id);
        idx = find(name);
    }
    return idx;
}

static void replay(const char *root)
{
    int rows = 0, checked = 0, other = 0;
    for (size_t m = 0; m < sizeof modules / sizeof *modules; m++) {
        char rel[128];
        snprintf(rel, sizeof rel, "tests/data/%s.tsv", modules[m]);
        char *text = read_file(root, rel);
        if (text == NULL) {
            continue;
        }
        for (char *line = strtok(text, "\n"); line != NULL; line = strtok(NULL, "\n")) {
            char *cells[16];
            char *copy = strdup(line);
            int nc = split(copy, '\t', cells, 16);
            if (strcmp(cells[0], "function") == 0) {
                free(copy);
                continue;
            }
            /* a row named check_... checks the reference data for another test: it is not a function row */
            if (strncmp(cells[0], "check_", 6) == 0) {
                other++;
                free(copy);
                continue;
            }
            char *colon = strchr(cells[0], ':');
            char *mode = NULL;
            if (colon) {
                *colon = '\0';
                mode = colon + 1;
            }
            int idx = lookup(modules[m], cells[0]);
            rows++;
            if (idx < 0) {
                CHECK(0, "%s: no library function for the row named %s", modules[m], cells[0]);
                free(copy);
                continue;
            }
            const rmx_fn *f = rmx_fn_at(idx);
            double x[8], want = NAN;
            for (int i = 0; i < f->n; i++) {
                x[i] = strtod(cells[1 + i], NULL);
            }
            for (int i = 1 + f->n; i < nc; i++) {
                if (cells[i][0] != '\0') {
                    want = strtod(cells[i], NULL);
                    break;
                }
            }
            LPXLOPER12 r = call(idx, mode, x, NULL);
            if (is_err(r, -1)) {
                CHECK(0, "%s %s: the add-in returned an error", modules[m], line);
            } else {
                checked++;
                CHECK(close_to(num(r), want, 1e-6), "%s %s: got %.17g want %.17g", modules[m], line, num(r), want);
            }
            rmx_xl_free(r);
            /* Replay the same oracle row through the range layer, with explicit default settings. */
            if (!f->mode) {
                LPXLOPER12 ranges[8];
                for (int j = 0; j < f->n; j++) {
                    double pair[2] = {x[j], x[j]};
                    ranges[j] = range(pair, 2);
                }
                LPXLOPER12 defaults = rmx_make_str("blackhole:\n");
                r = rmx_xl_batch(idx, ranges, defaults);
                CHECK(r && (r->xltype & 0xFFFu) == xltypeMulti, "%s range replay shape", f->name);
                if (r && (r->xltype & 0xFFFu) == xltypeMulti) {
                    for (int j = 0; j < 2; j++) {
                        CHECK(close_to(num(&r->val.array.lparray[j]), want, 1e-6), "%s range replay value", f->name);
                    }
                }
                rmx_xl_free(r);
                rmx_xl_free(defaults);
                for (int j = 0; j < f->n; j++) {
                    rmx_xl_free(ranges[j]);
                }
            }
            free(copy);
        }
        free(text);
    }
    CHECK(rows > 100, "only %d function rows", rows);
    CHECK(checked == rows, "%d of %d function rows were checked", checked, rows);
    printf("replay: %d of %d function rows checked; %d check rows belong to other tests\n", checked, rows, other);
}

/* ---- one invalid input for each function, in each form ---- */
static void invalid(void)
{
    double bad[8], zero[8] = {0}, ok[8] = {0.5, 0.5, 0.5, 0.5, 0.5, 0.5, 0.5, 0.5};
    for (int i = 0; i < 8; i++) {
        bad[i] = NAN;
    }
    for (int i = 0; i < RMX_COUNT; i++) {
        const rmx_fn *f = rmx_fn_at(i);
        LPXLOPER12 r = call(i, "berti06_l2_m2_n0", bad, NULL);
        CHECK(is_err(r, xlerrNum), "%s: NaN gives #NUM!", f->name);
        const rmx_error *e = rmx_error_last();
        CHECK(e->kind[0] != '\0' && e->argument[0] != '\0' && e->reason[0] != '\0', "%s: error text is empty", f->name);
        rmx_xl_free(r);
        r = call_u(i, "berti06_l2_m2_n0", bad, zero, NULL);
        CHECK(is_err(r, -1), "%s_u: NaN gives an error cell", f->name);
        rmx_xl_free(r);
        r = call_p(i, "berti06_l2_m2_n0", bad, zero, NULL);
        CHECK(is_err(r, -1), "%s_p: NaN gives an error cell", f->name);
        rmx_xl_free(r);
        /* a text where a number belongs gives #VALUE! and names the argument */
        LPXLOPER12 a[9], t = rmx_make_str("x");
        int k = 0;
        if (f->mode) {
            a[k++] = rmx_make_str("berti06_l2_m2_n0");
        }
        for (int j = 0; j < f->n; j++) {
            a[k++] = j == 0 ? t : rmx_make_num(ok[j]);
        }
        r = rmx_xl_plain(i, a, NULL);
        CHECK(is_err(r, xlerrValue), "%s: text gives #VALUE!", f->name);
        CHECK(strcmp(rmx_error_last()->kind, "BadArgument") == 0 && rmx_error_last()->argument[0] != '\0',
              "%s: BadArgument names the argument", f->name);
        rmx_xl_free(r);
        for (int j = 0; j < k; j++) {
            rmx_xl_free(a[j]);
        }
    }
    LPXLOPER12 le = rmx_xl_last_error();
    CHECK((le->xltype & 0xFFFu) == xltypeStr && le->val.str[0] > 0, "last error text");
    rmx_xl_free(le);
}

/* ---- uncertain forms ---- */
static void uncertain(void)
{
    int idx = find("kerr_isco_radius_rg");
    double x[1] = {0.5}, sd[1] = {0.01};
    LPXLOPER12 r = call_u(idx, NULL, x, sd, NULL), plain = call(idx, NULL, x, NULL);
    CHECK(r && (r->xltype & 0xFFFu) == xltypeMulti && r->val.array.columns == 3, "u result is 1 by 3");
    CHECK(close_to(num(&r->val.array.lparray[0]), num(plain), 1e-15), "u value equals plain value");
    CHECK(num(&r->val.array.lparray[1]) > 0, "u std_dev > 0");
    rmx_xl_free(r);
    sd[0] = -1;
    r = call_u(idx, NULL, x, sd, NULL);
    CHECK(is_err(r, xlerrValue) && strcmp(rmx_error_last()->kind, "BadStdDev") == 0, "negative std_dev is #VALUE!");
    rmx_xl_free(r);
    rmx_xl_free(plain);
    /* propagate: gradient and a correlation matrix */
    int g = find("tde_tidal_radius");
    double v[3] = {1e6, 1, 1}, s3[3] = {1e4, 0.1, 0.1}, corr[9] = {1, 0.5, 0, 0.5, 1, 0, 0, 0, 1};
    r = call_p(g, NULL, v, s3, NULL);
    LPXLOPER12 rc = call_p(g, NULL, v, s3, corr);
    CHECK(r && (r->xltype & 0xFFFu) == xltypeMulti && r->val.array.columns == 6, "propagate result is 1 by 3+n");
    CHECK(rc && num(&rc->val.array.lparray[1]) != num(&r->val.array.lparray[1]), "correlation changes std_dev");
    CHECK(num(&r->val.array.lparray[3]) > 0, "gradient is given");
    rmx_xl_free(r);
    corr[1] = 2.0;
    rmx_xl_free(rc);
    rc = call_p(g, NULL, v, s3, corr);
    CHECK(is_err(rc, xlerrValue) && strcmp(rmx_error_last()->kind, "BadCorrelation") == 0, "bad correlation");
    rmx_xl_free(rc);
}

/* ---- settings ---- */
static void settings_checks(const char *root)
{
    int idx = find("kerr_gravitational_radius");
    double one[1] = {1.0};
    LPXLOPER12 base = call(idx, NULL, one, NULL);
    LPXLOPER12 other = call(idx, NULL, one, "blackhole:\n  constants.speed_of_light: 3e8\n");
    CHECK(num(base) != num(other) && !isnan(num(other)), "settings argument changes the result");
    rmx_xl_free(other);
    other = call(idx, NULL, one, "blackhole:\n  constants.gravity: 1\n");
    CHECK(is_err(other, xlerrValue) && strcmp(rmx_error_last()->kind, "UnknownKey") == 0, "bad settings text");
    rmx_xl_free(other);
    /* the text of the defaults is accepted back, with the same result */
    LPXLOPER12 text = rmx_xl_settings(NULL);
    char *yaml = (char *)malloc(131072);
    rmx_str_utf8(text, yaml, 131072);
    other = call(idx, NULL, one, yaml);
    CHECK(close_to(num(other), num(base), 1e-15), "yaml of the settings round trip");
    rmx_xl_free(other);
    /* set the default, then a call without settings uses it */
    LPXLOPER12 fast = rmx_make_str("blackhole:\n  constants.speed_of_light: 3e8\n");
    LPXLOPER12 set = rmx_xl_set_default(fast);
    LPXLOPER12 after = call(idx, NULL, one, NULL);
    CHECK(num(after) != num(base), "set_default changes the default");
    rmx_xl_free(set);
    rmx_xl_free(after);
    set = rmx_xl_set_default(text);
    after = call(idx, NULL, one, NULL);
    CHECK(close_to(num(after), num(base), 1e-15), "set_default back to the defaults");
    rmx_xl_free(after);
    rmx_xl_free(set);
    rmx_xl_free(fast);
    free(yaml);
    rmx_xl_free(text);
    rmx_xl_free(base);
    /* file and environment */
    LPXLOPER12 path = rmx_make_str("excel-xll/tests/settings_c.yaml");
    char full[1100];
    snprintf(full, sizeof full, "%s/excel-xll/tests/settings_c.yaml", root);
    rmx_xl_free(path);
    path = rmx_make_str(full);
    text = rmx_xl_settings_from_file(path);
    CHECK((text->xltype & 0xFFFu) == xltypeStr, "settings from a file");
    LPXLOPER12 key = rmx_make_str("constants.speed_of_light"), got = rmx_xl_settings_get(key, text);
    CHECK(num(got) == 3e8, "file value is in the settings");
    rmx_xl_free(got);
    rmx_xl_free(text);
    rmx_xl_free(path);
    path = rmx_make_str("/no/such/file.yaml");
    text = rmx_xl_settings_from_file(path);
    CHECK(is_err(text, xlerrValue) && strcmp(rmx_error_last()->kind, "Io") == 0, "missing file");
    rmx_xl_free(text);
    rmx_xl_free(path);
#ifndef _WIN32
    setenv("RICEMATH_BLACKHOLE_CONSTANTS__SPEED_OF_LIGHT", "2.9e8", 1);
    text = rmx_xl_settings_from_env();
    got = rmx_xl_settings_get(key, text);
    CHECK(num(got) == 2.9e8, "environment variable value %.17g", num(got));
    rmx_xl_free(got);
    rmx_xl_free(text);
    unsetenv("RICEMATH_BLACKHOLE_CONSTANTS__SPEED_OF_LIGHT");
#endif
    rmx_xl_free(key);
    LPXLOPER12 desc = rmx_xl_describe(NULL);
    CHECK(desc->val.array.rows > 10 && desc->val.array.columns == 7, "describe has a row for each key");
    rmx_xl_free(desc);
}

static void config_cases(const char *root)
{
    char *text = read_file(root, "spec/config_cases.tsv");
    int cases = 0;
    CHECK(text != NULL, "spec/config_cases.tsv is missing");
    char *rest = text;
    for (char *line = next_line(&rest); line != NULL; line = next_line(&rest)) {
        char *cells[6];
        if (line[0] == '#' || split(line, '\t', cells, 6) < 4) {
            continue;
        }
        char *id = cells[0], *expect = cells[3], *checks = cells[4];
        char *body = cells[2];
        unescape(body);
        rmx_block b;
        rmx_error e;
        size_t applied = 0;
        cases++;
        CHECK(rmx_block_new(&b, &e) == 0, "default settings");
        int status = rmx_apply_text(&b, body, strcmp(cells[1], "yaml") == 0 ? 0 : 1, &applied, &e);
        if (strncmp(expect, "ok ", 3) == 0) {
            CHECK(status == 0 && applied == (size_t)atoi(expect + 3), "%s: want %s, status %d applied %zu", id, expect, status, applied);
        } else {
            char kind[40];
            int line_no = 0;
            sscanf(expect, "error %39s %d", kind, &line_no);
            CHECK(status != 0 && strcmp(e.kind, kind) == 0 && e.line == line_no, "%s: want %s, got %s line %d", id, expect, e.kind, e.line);
        }
        for (char *pair = strtok(checks, ";"); pair != NULL && checks[0]; pair = strtok(NULL, ";")) {
            char key[160];
            double value = 0, sd = 0;
            rm_blackhole_measured m;
            rm_blackhole_detail d;
            memset(&d, 0, sizeof d);
            char *eq = strchr(pair, '=');
            if (eq == NULL) {
                continue;
            }
            snprintf(key, sizeof key, "%.*s", (int)(eq - pair), pair);
            sscanf(eq + 1, "%lf %lf", &value, &sd);
            int st = rm_blackhole_settings_get(b.p, (const uint8_t *)key, strlen(key), &m, &d);
            CHECK(st == 0 && close_to(m.value, value, 1e-12) && close_to(m.std_dev, sd, 1e-12) , "%s: %s", id, key);
        }
        rmx_block_free(&b);
    }
    free(text);
    CHECK(cases > 30, "only %d config cases", cases);
    printf("config: %d cases\n", cases);
}

static void registration(void)
{
    CHECK(RMX_COUNT > 40, "function count %d", RMX_COUNT);
    CHECK(rmx_reg_count() == 3 * RMX_COUNT + 19, "registration count");
    for (int i = 0; i < rmx_reg_count(); i++) {
        rmx_reg r, q;
        CHECK(rmx_reg_get(i, &r) == 0 && (int)strlen(r.type_text) == r.nargs + 1 && r.nargs <= 255 &&
                  strncmp(r.excel_name, "BLACKHOLE_", 10) == 0 && strncmp(r.symbol, "rmx_", 4) == 0, "registration %d", i);
        for (int j = 0; j < i; j++) {
            rmx_reg_get(j, &q);
            CHECK(strcmp(q.excel_name, r.excel_name) != 0 && strcmp(q.symbol, r.symbol) != 0, "duplicate name %s", r.excel_name);
        }
    }
}

/* Given worksheet settings edits, When applied, Then only the returned YAML changes. */
static void settings_updates(void)
{
    LPXLOPER12 key = rmx_make_str("radiative_efficiency"), value = rmx_xl_settings_get(key, NULL);
    LPXLOPER12 zero = rmx_make_num(0), one = rmx_make_num(1);
    LPXLOPER12 edited = rmx_xl_settings_update(0, key, value, zero, NULL);
    CHECK(edited && (edited->xltype & 0xFFFu) == xltypeStr, "numeric setter returns YAML");
    LPXLOPER12 checked = rmx_xl_settings_check(edited, 0);
    CHECK(num(checked) == 1, "validate edited settings");
    rmx_xl_free(checked);
    LPXLOPER12 missing = rmx_xl_settings_update(0, key, NULL, NULL, NULL);
    CHECK(is_err(missing, xlerrValue) && strcmp(rmx_error_last()->argument, "value") == 0, "missing numeric setting names its argument");
    rmx_xl_free(missing);
    LPXLOPER12 negative = rmx_make_num(-num(value));
    missing = rmx_xl_settings_update(0, key, value, negative, NULL);
    CHECK(is_err(missing, xlerrValue), "negative setting standard deviation");
    rmx_xl_free(missing);
    rmx_xl_free(negative);
    LPXLOPER12 got = rmx_xl_settings_get(key, edited);
    CHECK(num(got) == num(value), "numeric setter readback");
    rmx_xl_free(got);
    LPXLOPER12 hash = rmx_xl_settings_check(edited, 1);
    char hash_text[32], expected[32];
    rmx_str_utf8(hash, hash_text, sizeof hash_text);
    rmx_error e;
    rmx_block b;
    uint64_t fingerprint = 0;
    rm_blackhole_detail d = {0};
    char yaml[32768];
    rmx_str_utf8(edited, yaml, sizeof yaml);
    CHECK(rmx_settings_with_text(&b, yaml, &e) == 0, "fingerprint settings block");
    CHECK(rm_blackhole_settings_fingerprint(b.p, &fingerprint, &d) == 0, "C fingerprint");
    snprintf(expected, sizeof expected, "%" PRIu64, fingerprint);
    CHECK(strcmp(expected, hash_text) == 0, "fingerprint is exact decimal text");
    rmx_block_free(&b);
    rmx_xl_free(hash);
    rmx_xl_free(edited);
    /* Use equal large integers: the oracle is the exact identity n/n = 1. */
    LPXLOPER12 integer = rmx_make_str("9007199254740992");
    LPXLOPER12 fraction_key = rmx_make_str("constants.speed_of_light");
    edited = rmx_xl_settings_update(1, fraction_key, integer, integer, NULL);
    CHECK(!is_err(edited, -1), "fraction setter: %s: %s", rmx_error_last()->kind, rmx_error_last()->reason);
    got = rmx_xl_settings_get(fraction_key, edited);
    CHECK(num(got) == 1, "fraction text retains exact integers: got %.17g, %s: %s", num(got), rmx_error_last()->kind, rmx_error_last()->reason);
    rmx_xl_free(got);
    rmx_xl_free(edited);
    LPXLOPER12 bad = rmx_make_str("9223372036854775808");
    edited = rmx_xl_settings_update(1, key, bad, integer, NULL);
    CHECK(is_err(edited, xlerrValue), "overflow fraction integer");
    rmx_xl_free(edited);
    rmx_xl_free(bad);
    edited = rmx_xl_settings_update(1, key, one, zero, NULL);
    CHECK(is_err(edited, -1), "zero fraction denominator");
    rmx_xl_free(edited);
    rmx_xl_free(integer);
    rmx_xl_free(fraction_key);
    LPXLOPER12 named_key = rmx_make_str("constants"), named = rmx_make_str("codata2022_iau2015");
    edited = rmx_xl_settings_update(2, named_key, named, NULL, NULL);
    CHECK(edited && (edited->xltype & 0xFFFu) == xltypeStr, "named setter returns YAML");
    rmx_xl_free(edited);
    rmx_xl_free(named);
    named = rmx_make_str("unknown_set");
    edited = rmx_xl_settings_update(2, named_key, named, NULL, NULL);
    CHECK(is_err(edited, xlerrValue), "unknown named set");
    rmx_xl_free(edited);
    rmx_xl_free(named);
    rmx_xl_free(named_key);
    got = rmx_xl_settings_get(key, NULL);
    CHECK(num(got) == num(value), "setters leave session settings unchanged");
    rmx_xl_free(got);
    rmx_xl_free(key);
    rmx_xl_free(value);
    rmx_xl_free(zero);
    rmx_xl_free(one);
}

/* Given bad ranges, When batch evaluated, Then dimensions and cell errors are checked. */
static void batch_edges(void)
{
    int idx = find("kerr_orbital_frequency_hz");
    double values[2] = {1, 1};
    LPXLOPER12 a[3] = {range(values, 2), range(values, 2), rmx_make_num(1)};
    LPXLOPER12 r = rmx_xl_batch(idx, a, NULL);
    CHECK(is_err(r, xlerrValue), "batch shape mismatch");
    rmx_xl_free(r);
    for (int i = 0; i < 3; i++) {
        rmx_xl_free(a[i]);
    }
    idx = find("kerr_horizon_radius_rg");
    a[0] = range(values, 2);
    a[0]->val.array.rows = 2;
    a[0]->val.array.columns = 1;
    r = rmx_xl_batch(idx, a, NULL);
    CHECK(r && r->val.array.rows == 2 && r->val.array.columns == 1, "batch preserves column shape");
    rmx_xl_free(r);
    a[0]->val.array.lparray[1].xltype = xltypeErr;
    a[0]->val.array.lparray[1].val.err = xlerrNA;
    r = rmx_xl_batch(idx, a, NULL);
    CHECK(is_err(r, xlerrNA), "batch passes through cell error");
    rmx_xl_free(r);
    rmx_xl_free(a[0]);
}

static void example(void)
{
    double a[1] = {0.5}, sd[1] = {0.01}, m[3] = {1e6, 1.0, 1.0};
    LPXLOPER12 r = call(find("kerr_isco_radius_rg"), NULL, a, NULL);
    printf("=BLACKHOLE_KERR_ISCO_RADIUS_RG(0.5)  ->  %.6f\n", num(r));
    rmx_xl_free(r);
    r = call_u(find("kerr_isco_radius_rg"), NULL, a, sd, NULL);
    printf("=BLACKHOLE_KERR_ISCO_RADIUS_RG_U(0.5, 0.01)  ->  %.6f  %.6f\n", num(&r->val.array.lparray[0]),
           num(&r->val.array.lparray[1]));
    rmx_xl_free(r);
    r = call(find("tde_tidal_radius"), NULL, m, NULL);
    printf("=BLACKHOLE_TDE_TIDAL_RADIUS(1E6, 1, 1)  ->  %.6e\n", num(r));
    rmx_xl_free(r);
    a[0] = 2.0;
    r = call(find("kerr_isco_radius_rg"), NULL, a, NULL);
    printf("=BLACKHOLE_KERR_ISCO_RADIUS_RG(2)  ->  %s\n", is_err(r, xlerrNum) ? "#NUM!" : "?");
    printf("=BLACKHOLE_LAST_ERROR()  ->  %s: %s (argument %s)\n", rmx_error_last()->kind, rmx_error_last()->reason,
           rmx_error_last()->argument);
    rmx_xl_free(r);
}

int main(int argc, char **argv)
{
    if (argc == 2 && strcmp(argv[1], "example") == 0) {
        example();
        return 0;
    }
    const char *root = argc > 1 ? argv[1] : ".";
    registration();
    replay(root);
    invalid();
    uncertain();
    settings_checks(root);
    config_cases(root);
    settings_updates();
    batch_edges();
    printf(failures ? "excel-xll host test: %d failures\n" : "excel-xll host test: passed\n", failures);
    return failures ? 1 : 0;
}
