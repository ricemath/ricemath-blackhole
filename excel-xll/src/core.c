/* The table of functions, the error text and the settings. No Excel type is used here. */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include "rmx.h"

#define RMX_PICK_0(name) rm_blackhole_##name
#define RMX_PICK_1(name) rm_blackhole_##name##_with
#define RMX_PICK(s, name) RMX_PICK_##s(name)

static rmx_fn table[RMX_COUNT];
static int table_ready;

const rmx_fn *rmx_fn_at(int idx)
{
    if (!table_ready) {
#define RMX_UDF(name_, n_, mode_, s_, args_)                                                                         \
    table[RMX_IDX_##name_].name = #name_;                                                                            \
    table[RMX_IDX_##name_].n = n_;                                                                                   \
    table[RMX_IDX_##name_].mode = mode_;                                                                             \
    table[RMX_IDX_##name_].has_s = s_;                                                                               \
    table[RMX_IDX_##name_].plain_kind = 100 * s_ + 10 * mode_ + n_;                                                  \
    table[RMX_IDX_##name_].plain_args = args_;                                                                       \
    table[RMX_IDX_##name_].plain = (rmx_any)RMX_PICK(s_, name_);
#include "udf_list.h"
#undef RMX_UDF
#define RMX_UDF_U(name_, n_, mode_, us_, ps_, uargs_, pargs_)                                                        \
    table[RMX_IDX_##name_].u_s = us_;                                                                                \
    table[RMX_IDX_##name_].p_s = ps_;                                                                                \
    table[RMX_IDX_##name_].u_kind = 100 * us_ + 10 * mode_ + n_;                                                     \
    table[RMX_IDX_##name_].prop_kind = 10 * ps_ + mode_;                                                             \
    table[RMX_IDX_##name_].u_args = uargs_;                                                                          \
    table[RMX_IDX_##name_].prop_args = pargs_;                                                                       \
    table[RMX_IDX_##name_].u = (rmx_any)rm_blackhole_##name_##_u;                                                    \
    table[RMX_IDX_##name_].prop = (rmx_any)rm_blackhole_##name_##_propagate;
#include "udf_u_list.h"
#undef RMX_UDF_U
        table_ready = 1;
    }
    return (idx >= 0 && idx < RMX_COUNT) ? &table[idx] : NULL;
}

/* ---- errors ---- */
static rmx_error last_error;

const char *rmx_kind_name(int status)
{
    switch (status) {
    case 1: return "NullPointer";
    case 2: return "Internal";
    case 3: return "BadArgument";
    case 4: return "BufferTooSmall";
    case 10: case 33: return "OutOfRange";
    case 11: return "NotFinite";
    case 20: return "BadStdDev";
    case 21: return "BadCorrelation";
    case 22: return "Unavailable";
    case 30: return "UnknownKey";
    case 31: return "UnknownSet";
    case 32: return "BadNumber";
    case 34: return "NegativeStdDev";
    case 35: return "BadSyntax";
    case 36: return "TooDeep";
    case 37: return "DuplicateKey";
    case 38: return "DuplicateSection";
    case 39: return "NotSupported";
    case 100: return "Io";
    default: return "Unknown";
    }
}

static void copy_text(char *dst, size_t cap, const void *src, size_t n)
{
    if (n >= cap) {
        n = cap - 1;
    }
    if (src != NULL && n > 0) {
        memcpy(dst, src, n);
    }
    dst[n] = '\0';
}

void rmx_error_set(rmx_error *e, int status, const char *argument, const char *reason)
{
    memset(e, 0, sizeof *e);
    e->status = status;
    snprintf(e->kind, sizeof e->kind, "%s", rmx_kind_name(status));
    snprintf(e->argument, sizeof e->argument, "%s", argument);
    snprintf(e->reason, sizeof e->reason, "%s", reason);
}

void rmx_error_from_detail(rmx_error *e, int status, const rm_blackhole_detail *d)
{
    memset(e, 0, sizeof *e);
    e->status = status;
    snprintf(e->kind, sizeof e->kind, "%s", rmx_kind_name(status));
    copy_text(e->argument, sizeof e->argument, d->argument, d->argument_len);
    copy_text(e->reason, sizeof e->reason, d->reason, d->reason_len);
    e->line = (int)d->line;
}

const rmx_error *rmx_error_last(void)
{
    return &last_error;
}

void rmx_error_remember(const rmx_error *e)
{
    last_error = *e;
}

/* ---- settings ---- */
int rmx_block_new(rmx_block *b, rmx_error *e)
{
    size_t size = 0, align = 1;
    rm_blackhole_detail d;
    memset(&d, 0, sizeof d);
    b->raw = b->p = NULL;
    rm_blackhole_settings_size(&size);
    rm_blackhole_settings_align(&align);
    b->raw = malloc(size + align);
    if (b->raw == NULL) {
        rmx_error_set(e, 2, "", "out of memory");
        return 2;
    }
    uintptr_t addr = (uintptr_t)b->raw;
    b->p = (char *)b->raw + (align - addr % align) % align;
    int status = rm_blackhole_settings_default(b->p, &d);
    if (status != 0) {
        rmx_error_from_detail(e, status, &d);
        rmx_block_free(b);
    }
    return status;
}

void rmx_block_free(rmx_block *b)
{
    free(b->raw);
    b->raw = b->p = NULL;
}

static int block_clone(rmx_block *dst, const void *src, rmx_error *e)
{
    size_t size = 0;
    int status = rmx_block_new(dst, e);
    if (status == 0) {
        rm_blackhole_settings_size(&size);
        memcpy(dst->p, src, size);
    }
    return status;
}

int rmx_apply_text(rmx_block *b, const char *text, int form, size_t *applied, rmx_error *e)
{
    rm_blackhole_detail d;
    size_t n = 0;
    memset(&d, 0, sizeof d);
    int status = form == 0
        ? rm_blackhole_settings_apply_yaml(b->p, (const uint8_t *)text, strlen(text), &n, &d)
        : rm_blackhole_settings_apply_env_text(b->p, (const uint8_t *)text, strlen(text), &n, &d);
    if (status != 0) {
        rmx_error_from_detail(e, status, &d);
    } else if (applied != NULL) {
        *applied = n;
    }
    return status;
}

int rmx_apply_file(rmx_block *b, const char *path, rmx_error *e)
{
    FILE *f = fopen(path, "rb");
    if (f == NULL) {
        rmx_error_set(e, 100, "file", "cannot read the file");
        return 100;
    }
    size_t cap = 1u << 20, len = 0;
    char *buf = (char *)malloc(cap + 1);
    if (buf != NULL) {
        len = fread(buf, 1, cap, f);
        buf[len] = '\0';
    }
    fclose(f);
    if (buf == NULL || len == cap) {
        free(buf);
        rmx_error_set(e, 100, "file", "cannot read the file (too large)");
        return 100;
    }
    int status = rmx_apply_text(b, buf, 0, NULL, e);
    free(buf);
    return status;
}

#ifdef _WIN32
#define RMX_ENVIRON _environ
#else
extern char **environ;
#define RMX_ENVIRON environ
#endif

static int order(const void *pa, const void *pb)
{
    /* a value before its _SD, a set before its coefficients (a name with "__") */
    const char *a = *(const char *const *)pa, *b = *(const char *const *)pb;
    size_t la = strcspn(a, "="), lb = strcspn(b, "=");
    int sa = la >= 3 && strncmp(a + la - 3, "_SD", 3) == 0, sb = lb >= 3 && strncmp(b + lb - 3, "_SD", 3) == 0;
    if (sa != sb) {
        return sa - sb;
    }
    int da = memchr(a, '_', la) != NULL && strstr(a, "__") != NULL && strstr(a, "__") < a + la;
    int db = memchr(b, '_', lb) != NULL && strstr(b, "__") != NULL && strstr(b, "__") < b + lb;
    if (da != db) {
        return da - db;
    }
    return strcmp(a, b);
}

int rmx_apply_environment(rmx_block *b, rmx_error *e)
{
    static const char prefix[] = "RICEMATH_BLACKHOLE_";
    size_t count = 0, cap = 0;
    const char **list = NULL;
    for (char **p = RMX_ENVIRON; p != NULL && *p != NULL; p++) {
        if (strncmp(*p, prefix, sizeof prefix - 1) == 0 && strchr(*p, '=') != NULL) {
            if (count == cap) {
                cap = cap ? cap * 2 : 16;
                list = (const char **)realloc((void *)list, cap * sizeof *list);
                if (list == NULL) {
                    rmx_error_set(e, 2, "", "out of memory");
                    return 2;
                }
            }
            list[count++] = *p;
        }
    }
    if (count > 1) {
        qsort((void *)list, count, sizeof *list, order);
    }
    int status = 0;
    for (size_t i = 0; i < count && status == 0; i++) {
        const char *eq = strchr(list[i], '=');
        rm_blackhole_detail d;
        int32_t used = 0;
        memset(&d, 0, sizeof d);
        status = rm_blackhole_settings_apply_env_var(b->p, (const uint8_t *)list[i], (size_t)(eq - list[i]),
                                                     (const uint8_t *)eq + 1, strlen(eq + 1), &used, &d);
        if (status != 0) {
            rmx_error_from_detail(e, status, &d);
            copy_text(e->argument, sizeof e->argument, list[i], (size_t)(eq - list[i]));
        }
    }
    free((void *)list);
    return status;
}

static rmx_block process_default;

const void *rmx_default_settings(rmx_error *e)
{
    if (process_default.p == NULL) {
        rmx_block b;
        const char *path = getenv("RICEMATH_CONFIG");
        if (rmx_block_new(&b, e) != 0) {
            return NULL;
        }
        if ((path != NULL && path[0] != '\0' && rmx_apply_file(&b, path, e) != 0) || rmx_apply_environment(&b, e) != 0) {
            rmx_block_free(&b);
            return NULL;
        }
        process_default = b;
    }
    return process_default.p;
}

int rmx_default_set(const char *yaml_utf8, rmx_error *e)
{
    rmx_block b;
    int status = rmx_block_new(&b, e);
    if (status == 0) {
        status = rmx_apply_text(&b, yaml_utf8, 0, NULL, e);
    }
    if (status != 0) {
        rmx_block_free(&b);
        return status;
    }
    rmx_block_free(&process_default);
    process_default = b;
    return 0;
}

/* A copy of the process settings with the YAML text applied; used by the settings argument of a call. */
int rmx_settings_with_text(rmx_block *out, const char *yaml_utf8, rmx_error *e)
{
    const void *base = rmx_default_settings(e);
    if (base == NULL) {
        return e->status ? e->status : 2;
    }
    int status = block_clone(out, base, e);
    if (status == 0 && yaml_utf8 != NULL && yaml_utf8[0] != '\0') {
        status = rmx_apply_text(out, yaml_utf8, 0, NULL, e);
        if (status != 0) {
            rmx_block_free(out);
        }
    }
    return status;
}

char *rmx_settings_text(const void *b, rmx_error *e)
{
    rm_blackhole_detail d;
    size_t needed = 0;
    memset(&d, 0, sizeof d);
    int status = rm_blackhole_settings_yaml(b, NULL, 0, &needed, &d);
    if (status != 0 && status != RM_BLACKHOLE_BUFFER_TOO_SMALL) {
        rmx_error_from_detail(e, status, &d);
        return NULL;
    }
    char *buf = (char *)malloc(needed + 1);
    if (buf == NULL) {
        rmx_error_set(e, 2, "", "out of memory");
        return NULL;
    }
    status = rm_blackhole_settings_yaml(b, (uint8_t *)buf, needed + 1, &needed, &d);
    if (status != 0) {
        free(buf);
        rmx_error_from_detail(e, status, &d);
        return NULL;
    }
    buf[needed] = '\0';
    return buf;
}
