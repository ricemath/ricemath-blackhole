/* Internal header of the Excel add-in: the table of the C library functions, the settings, and the XLOPER12 layer.
 * Nothing here needs Excel or Windows, so the host test program runs the same code as the add-in. */
#ifndef RMX_H
#define RMX_H

#include <stddef.h>
#include <stdint.h>
#include "ricemath_blackhole.h"
#include "xlcall_decl.h"

#ifdef _WIN32
#define RMX_EXPORT __declspec(dllexport)
#define RMX_CALL __stdcall
#else
#define RMX_EXPORT
#define RMX_CALL
#endif

enum {
#define RMX_UDF(name, n, mode, s, args) RMX_IDX_##name,
#include "udf_list.h"
#undef RMX_UDF
    RMX_COUNT
};

typedef void (*rmx_any)(void);

/* One function of the C library: its name, its arguments and the shape of its three calls. */
typedef struct rmx_fn {
    const char *name;
    int n, mode;
    int plain_kind, u_kind, prop_kind;
    int has_s, u_s, p_s;
    const char *plain_args, *u_args, *prop_args;
    rmx_any plain, u, prop;
} rmx_fn;

const rmx_fn *rmx_fn_at(int idx); /* the table is built from udf_list.h and udf_u_list.h */

int rmx_plain(const rmx_fn *f, const void *s, const uint8_t *m, size_t ml, const double *v, const double *sd,
              const double *corr, double *out, double *grad, rm_blackhole_detail *d);
int rmx_u(const rmx_fn *f, const void *s, const uint8_t *m, size_t ml, const double *v, const double *sd,
          const double *corr, rm_blackhole_uncertain *out, double *grad, rm_blackhole_detail *d);
int rmx_prop(const rmx_fn *f, const void *s, const uint8_t *m, size_t ml, const double *v, const double *sd,
             const double *corr, rm_blackhole_uncertain *out, double *grad, rm_blackhole_detail *d);

/* ---- errors: the kind name, the argument and the reason of the last failure ---- */
typedef struct rmx_error {
    int status;
    char kind[32], argument[64], reason[160];
    int line;
} rmx_error;
const char *rmx_kind_name(int status);
void rmx_error_set(rmx_error *e, int status, const char *argument, const char *reason);
void rmx_error_from_detail(rmx_error *e, int status, const rm_blackhole_detail *d);
const rmx_error *rmx_error_last(void);
void rmx_error_remember(const rmx_error *e);

/* ---- settings: a block of the C library, aligned; the text goes to the parser of the C library ---- */
typedef struct rmx_block {
    void *raw, *p;
} rmx_block;
int rmx_block_new(rmx_block *b, rmx_error *e);
void rmx_block_free(rmx_block *b);
/* The settings of the process: the defaults, then the file of RICEMATH_CONFIG, then RICEMATH_BLACKHOLE_*. */
const void *rmx_default_settings(rmx_error *e);
int rmx_default_set(const char *yaml_utf8, rmx_error *e);
/* form 0: YAML, form 1: the text of variables (one NAME=value on each line). */
int rmx_apply_text(rmx_block *b, const char *text, int form, size_t *applied, rmx_error *e);
int rmx_apply_environment(rmx_block *b, rmx_error *e);
/* A copy of the process settings with a YAML text applied (the settings argument of a call). */
int rmx_settings_with_text(rmx_block *out, const char *yaml_utf8, rmx_error *e);
int rmx_apply_file(rmx_block *b, const char *path, rmx_error *e);
/* The YAML text of a block, in a buffer that the caller frees. */
char *rmx_settings_text(const void *b, rmx_error *e);

/* ---- the XLOPER12 layer: each result is allocated; Excel calls xlAutoFree12 to free it ---- */
LPXLOPER12 rmx_xl_plain(int idx, LPXLOPER12 *a, LPXLOPER12 settings);
LPXLOPER12 rmx_xl_u(int idx, LPXLOPER12 *a, LPXLOPER12 *sd, LPXLOPER12 settings);
LPXLOPER12 rmx_xl_propagate(int idx, LPXLOPER12 mode_key, LPXLOPER12 values, LPXLOPER12 sds, LPXLOPER12 corr,
                            LPXLOPER12 settings);
LPXLOPER12 rmx_xl_batch(int idx, LPXLOPER12 *a, LPXLOPER12 settings);
LPXLOPER12 rmx_xl_settings_update(int form, LPXLOPER12 key, LPXLOPER12 value, LPXLOPER12 extra, LPXLOPER12 settings);
LPXLOPER12 rmx_xl_settings_check(LPXLOPER12 settings, int fingerprint);
LPXLOPER12 rmx_xl_settings(LPXLOPER12 settings);
LPXLOPER12 rmx_xl_settings_from_file(LPXLOPER12 path);
LPXLOPER12 rmx_xl_settings_from_env(void);
LPXLOPER12 rmx_xl_set_default(LPXLOPER12 settings);
LPXLOPER12 rmx_xl_settings_get(LPXLOPER12 key, LPXLOPER12 settings);
LPXLOPER12 rmx_xl_describe(LPXLOPER12 settings);
LPXLOPER12 rmx_xl_last_error(void);
void rmx_xl_free(LPXLOPER12 x);

/* Text helpers for tests: a result as text, an XLOPER12 from a number or text (free with rmx_xl_free). */
LPXLOPER12 rmx_make_num(double v);
LPXLOPER12 rmx_make_str(const char *utf8);
size_t rmx_str_utf8(const XLOPER12 *x, char *buf, size_t cap);

/* ---- the registration records for xlfRegister ---- */
typedef struct rmx_reg {
    char symbol[128], excel_name[160], type_text[300], args_text[600];
    int nargs;
} rmx_reg;
int rmx_reg_count(void);
int rmx_reg_get(int i, rmx_reg *r);

#endif
