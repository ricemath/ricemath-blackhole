/* The exported settings functions of the add-in; each one calls the XLOPER12 layer. */
#include "rmx.h"

RMX_EXPORT LPXLOPER12 RMX_CALL rmx_settings(LPXLOPER12 settings) { return rmx_xl_settings(settings); }
RMX_EXPORT LPXLOPER12 RMX_CALL rmx_settings_from_file(LPXLOPER12 path) { return rmx_xl_settings_from_file(path); }
RMX_EXPORT LPXLOPER12 RMX_CALL rmx_settings_from_env(void) { return rmx_xl_settings_from_env(); }
RMX_EXPORT LPXLOPER12 RMX_CALL rmx_set_default(LPXLOPER12 settings) { return rmx_xl_set_default(settings); }
RMX_EXPORT LPXLOPER12 RMX_CALL rmx_settings_get(LPXLOPER12 key, LPXLOPER12 settings) { return rmx_xl_settings_get(key, settings); }
RMX_EXPORT LPXLOPER12 RMX_CALL rmx_settings_describe(LPXLOPER12 settings) { return rmx_xl_describe(settings); }
RMX_EXPORT LPXLOPER12 RMX_CALL rmx_last_error(void) { return rmx_xl_last_error(); }
