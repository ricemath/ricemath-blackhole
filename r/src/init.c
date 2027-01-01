/* Registration of the .Call routines. */
#include <R_ext/Rdynload.h>
#include "rmb.h"

#define ENTRY(name, n) {#name, (DL_FUNC)&name, n}

static const R_CallMethodDef calls[] = {
    ENTRY(rmb_call, 5),
    ENTRY(rmb_settings_default, 0),
    ENTRY(rmb_settings_validate, 1),
    ENTRY(rmb_settings_apply, 3),
    ENTRY(rmb_settings_apply_env_var, 3),
    ENTRY(rmb_settings_yaml, 1),
    ENTRY(rmb_settings_get, 2),
    ENTRY(rmb_settings_set, 4),
    ENTRY(rmb_settings_set_fraction, 4),
    ENTRY(rmb_settings_set_named, 3),
    ENTRY(rmb_settings_fingerprint, 1),
    ENTRY(rmb_settings_info, 0),
    ENTRY(rmb_function_names, 0),
    {NULL, NULL, 0}};

void R_init_ricemathblackhole(DllInfo *dll)
{
    R_registerRoutines(dll, NULL, calls, NULL, NULL);
    R_useDynamicSymbols(dll, FALSE);
}
