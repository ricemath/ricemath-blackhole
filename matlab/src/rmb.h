/* Internal header of the MATLAB package ricemath.blackhole. */
#ifndef RMB_H
#define RMB_H

#include <stddef.h>
#include <stdint.h>
#include "ricemath_blackhole.h"

/* One function of the C library: its name, its argument count and the calls of its forms (NULL: no such form). */
typedef struct rmb_fn {
    const char *name;
    int n;
    int mode;
    int (*plain)(const void *, const uint8_t *, size_t, const double *, double *, rm_blackhole_detail *);
    int (*u)(const void *, const uint8_t *, size_t, const rm_blackhole_measured *, rm_blackhole_uncertain *,
             rm_blackhole_detail *);
    int (*propagate)(const void *, const uint8_t *, size_t, const double *, const double *, const double *, double *,
                     rm_blackhole_uncertain *, rm_blackhole_detail *);
} rmb_fn;

extern const rmb_fn rmb_table[];
extern const int rmb_table_len;

#endif
