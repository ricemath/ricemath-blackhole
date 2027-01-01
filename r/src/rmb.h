/* Internal header of the R package ricemathblackhole. */
#ifndef RMB_H
#define RMB_H

#include <stddef.h>
#include <stdint.h>
#include <R.h>
#include <Rinternals.h>
#include "ricemath_blackhole.h"

typedef void (*rmb_any)(void);

/* One function of the C library: its name, its arguments and the shape of its plain and `_u` calls. */
typedef struct rmb_fn {
    const char *name;
    int n;
    int mode;
    int plain_kind;
    int u_kind;
    rmb_any plain;
    rmb_any u;
} rmb_fn;

extern const rmb_fn rmb_table[];
extern const int rmb_table_len;

int rmb_plain(const rmb_fn *f, const void *s, const uint8_t *m, size_t ml, const double *v, double *out,
              rm_blackhole_detail *d);
int rmb_u(const rmb_fn *f, const void *s, const uint8_t *m, size_t ml, const rm_blackhole_measured *v,
          rm_blackhole_uncertain *out, rm_blackhole_detail *d);

/* A failure is a list with the class "rmb_failure": status, argument, reason, line, index. */
SEXP rmb_failure(int status, const rm_blackhole_detail *d, int index);
/* The settings block of a raw vector, in memory with the right alignment. */
void *rmb_settings_block(SEXP raw);

SEXP rmb_call(SEXP name, SEXP settings, SEXP mode, SEXP args, SEXP sds);
SEXP rmb_settings_default(void);
SEXP rmb_settings_validate(SEXP settings);
SEXP rmb_settings_apply(SEXP settings, SEXP text, SEXP form);
SEXP rmb_settings_apply_env_var(SEXP settings, SEXP name, SEXP value);
SEXP rmb_settings_yaml(SEXP settings);
SEXP rmb_settings_get(SEXP settings, SEXP key);
SEXP rmb_settings_set(SEXP settings, SEXP key, SEXP value, SEXP std_dev);
SEXP rmb_settings_set_fraction(SEXP settings, SEXP key, SEXP num, SEXP den);
SEXP rmb_settings_set_named(SEXP settings, SEXP key, SEXP set_key);
SEXP rmb_settings_fingerprint(SEXP settings);
SEXP rmb_settings_info(void);
SEXP rmb_function_names(void);
SEXP rmb_settings_to_raw(const void *block);
void *rmb_settings_new(void);

#endif
