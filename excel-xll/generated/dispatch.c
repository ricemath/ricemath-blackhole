/* Written by tools/gen_excel_xll.py from capi/include/ricemath_blackhole.h. Do not edit. */
#include "rmx.h"

int rmx_plain(const rmx_fn *f, const void *s, const uint8_t *m, size_t ml, const double * v, const double *sd, const double *corr, double *out, double *grad, rm_blackhole_detail *d)
{
    (void)s; (void)m; (void)ml; (void)sd; (void)corr; (void)grad;
    switch (f->plain_kind) {
    case 1: return ((int32_t (*)(double, double *, rm_blackhole_detail *))f->plain)(v[0], out, d);
    case 2: return ((int32_t (*)(double, double, double *, rm_blackhole_detail *))f->plain)(v[0], v[1], out, d);
    case 3: return ((int32_t (*)(double, double, double, double *, rm_blackhole_detail *))f->plain)(v[0], v[1], v[2], out, d);
    case 4: return ((int32_t (*)(double, double, double, double, double *, rm_blackhole_detail *))f->plain)(v[0], v[1], v[2], v[3], out, d);
    case 6: return ((int32_t (*)(double, double, double, double, double, double, double *, rm_blackhole_detail *))f->plain)(v[0], v[1], v[2], v[3], v[4], v[5], out, d);
    case 11: return ((int32_t (*)(const uint8_t *, size_t, double, double *, rm_blackhole_detail *))f->plain)(m, ml, v[0], out, d);
    case 101: return ((int32_t (*)(const void *, double, double *, rm_blackhole_detail *))f->plain)(s, v[0], out, d);
    case 102: return ((int32_t (*)(const void *, double, double, double *, rm_blackhole_detail *))f->plain)(s, v[0], v[1], out, d);
    case 103: return ((int32_t (*)(const void *, double, double, double, double *, rm_blackhole_detail *))f->plain)(s, v[0], v[1], v[2], out, d);
    case 104: return ((int32_t (*)(const void *, double, double, double, double, double *, rm_blackhole_detail *))f->plain)(s, v[0], v[1], v[2], v[3], out, d);
    case 105: return ((int32_t (*)(const void *, double, double, double, double, double, double *, rm_blackhole_detail *))f->plain)(s, v[0], v[1], v[2], v[3], v[4], out, d);
    case 106: return ((int32_t (*)(const void *, double, double, double, double, double, double, double *, rm_blackhole_detail *))f->plain)(s, v[0], v[1], v[2], v[3], v[4], v[5], out, d);
    case 107: return ((int32_t (*)(const void *, double, double, double, double, double, double, double, double *, rm_blackhole_detail *))f->plain)(s, v[0], v[1], v[2], v[3], v[4], v[5], v[6], out, d);
    case 112: return ((int32_t (*)(const void *, const uint8_t *, size_t, double, double, double *, rm_blackhole_detail *))f->plain)(s, m, ml, v[0], v[1], out, d);
    default: return RM_BLACKHOLE_INTERNAL;
    }
}

int rmx_u(const rmx_fn *f, const void *s, const uint8_t *m, size_t ml, const double * v, const double *sd, const double *corr, rm_blackhole_uncertain *out, double *grad, rm_blackhole_detail *d)
{
    (void)s; (void)m; (void)ml; (void)sd; (void)corr; (void)grad;
    switch (f->u_kind) {
    case 1: { rm_blackhole_measured mv[8]; for (int i = 0; i < 1; i++) { mv[i].value = v[i]; mv[i].std_dev = sd[i]; } return ((int32_t (*)(rm_blackhole_measured, rm_blackhole_uncertain *, rm_blackhole_detail *))f->u)(mv[0], out, d); }
    case 2: { rm_blackhole_measured mv[8]; for (int i = 0; i < 2; i++) { mv[i].value = v[i]; mv[i].std_dev = sd[i]; } return ((int32_t (*)(rm_blackhole_measured, rm_blackhole_measured, rm_blackhole_uncertain *, rm_blackhole_detail *))f->u)(mv[0], mv[1], out, d); }
    case 3: { rm_blackhole_measured mv[8]; for (int i = 0; i < 3; i++) { mv[i].value = v[i]; mv[i].std_dev = sd[i]; } return ((int32_t (*)(rm_blackhole_measured, rm_blackhole_measured, rm_blackhole_measured, rm_blackhole_uncertain *, rm_blackhole_detail *))f->u)(mv[0], mv[1], mv[2], out, d); }
    case 4: { rm_blackhole_measured mv[8]; for (int i = 0; i < 4; i++) { mv[i].value = v[i]; mv[i].std_dev = sd[i]; } return ((int32_t (*)(rm_blackhole_measured, rm_blackhole_measured, rm_blackhole_measured, rm_blackhole_measured, rm_blackhole_uncertain *, rm_blackhole_detail *))f->u)(mv[0], mv[1], mv[2], mv[3], out, d); }
    case 6: { rm_blackhole_measured mv[8]; for (int i = 0; i < 6; i++) { mv[i].value = v[i]; mv[i].std_dev = sd[i]; } return ((int32_t (*)(rm_blackhole_measured, rm_blackhole_measured, rm_blackhole_measured, rm_blackhole_measured, rm_blackhole_measured, rm_blackhole_measured, rm_blackhole_uncertain *, rm_blackhole_detail *))f->u)(mv[0], mv[1], mv[2], mv[3], mv[4], mv[5], out, d); }
    case 11: { rm_blackhole_measured mv[8]; for (int i = 0; i < 1; i++) { mv[i].value = v[i]; mv[i].std_dev = sd[i]; } return ((int32_t (*)(const uint8_t *, size_t, rm_blackhole_measured, rm_blackhole_uncertain *, rm_blackhole_detail *))f->u)(m, ml, mv[0], out, d); }
    case 101: { rm_blackhole_measured mv[8]; for (int i = 0; i < 1; i++) { mv[i].value = v[i]; mv[i].std_dev = sd[i]; } return ((int32_t (*)(const void *, rm_blackhole_measured, rm_blackhole_uncertain *, rm_blackhole_detail *))f->u)(s, mv[0], out, d); }
    case 102: { rm_blackhole_measured mv[8]; for (int i = 0; i < 2; i++) { mv[i].value = v[i]; mv[i].std_dev = sd[i]; } return ((int32_t (*)(const void *, rm_blackhole_measured, rm_blackhole_measured, rm_blackhole_uncertain *, rm_blackhole_detail *))f->u)(s, mv[0], mv[1], out, d); }
    case 103: { rm_blackhole_measured mv[8]; for (int i = 0; i < 3; i++) { mv[i].value = v[i]; mv[i].std_dev = sd[i]; } return ((int32_t (*)(const void *, rm_blackhole_measured, rm_blackhole_measured, rm_blackhole_measured, rm_blackhole_uncertain *, rm_blackhole_detail *))f->u)(s, mv[0], mv[1], mv[2], out, d); }
    case 104: { rm_blackhole_measured mv[8]; for (int i = 0; i < 4; i++) { mv[i].value = v[i]; mv[i].std_dev = sd[i]; } return ((int32_t (*)(const void *, rm_blackhole_measured, rm_blackhole_measured, rm_blackhole_measured, rm_blackhole_measured, rm_blackhole_uncertain *, rm_blackhole_detail *))f->u)(s, mv[0], mv[1], mv[2], mv[3], out, d); }
    case 105: { rm_blackhole_measured mv[8]; for (int i = 0; i < 5; i++) { mv[i].value = v[i]; mv[i].std_dev = sd[i]; } return ((int32_t (*)(const void *, rm_blackhole_measured, rm_blackhole_measured, rm_blackhole_measured, rm_blackhole_measured, rm_blackhole_measured, rm_blackhole_uncertain *, rm_blackhole_detail *))f->u)(s, mv[0], mv[1], mv[2], mv[3], mv[4], out, d); }
    case 106: { rm_blackhole_measured mv[8]; for (int i = 0; i < 6; i++) { mv[i].value = v[i]; mv[i].std_dev = sd[i]; } return ((int32_t (*)(const void *, rm_blackhole_measured, rm_blackhole_measured, rm_blackhole_measured, rm_blackhole_measured, rm_blackhole_measured, rm_blackhole_measured, rm_blackhole_uncertain *, rm_blackhole_detail *))f->u)(s, mv[0], mv[1], mv[2], mv[3], mv[4], mv[5], out, d); }
    case 107: { rm_blackhole_measured mv[8]; for (int i = 0; i < 7; i++) { mv[i].value = v[i]; mv[i].std_dev = sd[i]; } return ((int32_t (*)(const void *, rm_blackhole_measured, rm_blackhole_measured, rm_blackhole_measured, rm_blackhole_measured, rm_blackhole_measured, rm_blackhole_measured, rm_blackhole_measured, rm_blackhole_uncertain *, rm_blackhole_detail *))f->u)(s, mv[0], mv[1], mv[2], mv[3], mv[4], mv[5], mv[6], out, d); }
    case 112: { rm_blackhole_measured mv[8]; for (int i = 0; i < 2; i++) { mv[i].value = v[i]; mv[i].std_dev = sd[i]; } return ((int32_t (*)(const void *, const uint8_t *, size_t, rm_blackhole_measured, rm_blackhole_measured, rm_blackhole_uncertain *, rm_blackhole_detail *))f->u)(s, m, ml, mv[0], mv[1], out, d); }
    default: return RM_BLACKHOLE_INTERNAL;
    }
}

int rmx_prop(const rmx_fn *f, const void *s, const uint8_t *m, size_t ml, const double * v, const double *sd, const double *corr, rm_blackhole_uncertain *out, double *grad, rm_blackhole_detail *d)
{
    (void)s; (void)m; (void)ml; (void)sd; (void)corr; (void)grad;
    switch (f->prop_kind) {
    case 0: return ((int32_t (*)(const double *, const double *, const double *, double *, rm_blackhole_uncertain *, rm_blackhole_detail *))f->prop)(v, sd, corr, grad, out, d);
    case 1: return ((int32_t (*)(const uint8_t *, size_t, const double *, const double *, const double *, double *, rm_blackhole_uncertain *, rm_blackhole_detail *))f->prop)(m, ml, v, sd, corr, grad, out, d);
    case 10: return ((int32_t (*)(const void *, const double *, const double *, const double *, double *, rm_blackhole_uncertain *, rm_blackhole_detail *))f->prop)(s, v, sd, corr, grad, out, d);
    case 11: return ((int32_t (*)(const void *, const uint8_t *, size_t, const double *, const double *, const double *, double *, rm_blackhole_uncertain *, rm_blackhole_detail *))f->prop)(s, m, ml, v, sd, corr, grad, out, d);
    default: return RM_BLACKHOLE_INTERNAL;
    }
}

