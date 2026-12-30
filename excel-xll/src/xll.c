/* The Windows entry points of the add-in: Excel calls these to load it, to register the functions and to free results.
 * The call into Excel goes through MdCallBack12, which Excel exports; no Excel library is needed. */
#ifdef _WIN32
#include <windows.h>
#include <stdlib.h>
#include <string.h>
#include "rmx.h"

typedef int(__stdcall *callback12)(int xlfn, int count, LPXLOPER12 *opers, LPXLOPER12 result);

static callback12 excel(void)
{
    static callback12 cb;
    if (cb == NULL) {
        FARPROC p = GetProcAddress(GetModuleHandleW(NULL), "MdCallBack12");
        memcpy(&cb, &p, sizeof cb);
    }
    return cb;
}

static void text_arg(XLOPER12 *x, const char *utf8)
{
    int n = MultiByteToWideChar(CP_UTF8, 0, utf8, -1, NULL, 0);
    XCHAR *s = (XCHAR *)calloc((size_t)n + 1, sizeof(XCHAR));
    if (s != NULL) {
        MultiByteToWideChar(CP_UTF8, 0, utf8, -1, (LPWSTR)(s + 1), n);
        s[0] = (XCHAR)(n > 0 ? n - 1 : 0);
    }
    x->xltype = xltypeStr;
    x->val.str = s;
}

RMX_EXPORT int RMX_CALL xlAutoOpen(void)
{
    XLOPER12 dll, res, opers[11];
    LPXLOPER12 args[11];
    callback12 cb = excel();
    if (cb == NULL) {
        return 0;
    }
    memset(&dll, 0, sizeof dll);
    cb(xlGetName, 0, NULL, &dll);
    for (int i = 0; i < rmx_reg_count(); i++) {
        rmx_reg r;
        rmx_reg_get(i, &r);
        memset(opers, 0, sizeof opers);
        opers[0] = dll;
        text_arg(&opers[1], r.symbol);
        text_arg(&opers[2], r.type_text);
        text_arg(&opers[3], r.excel_name);
        text_arg(&opers[4], r.args_text);
        opers[5].xltype = xltypeInt;
        opers[5].val.w = 1;
        text_arg(&opers[6], "Ricemath Blackhole");
        for (int k = 0; k < 11; k++) {
            args[k] = &opers[k];
        }
        for (int k = 7; k < 11; k++) {
            opers[k].xltype = xltypeMissing;
        }
        memset(&res, 0, sizeof res);
        cb(xlfRegister, 7, args, &res);
        for (int k = 1; k <= 6; k++) {
            if (k != 5) {
                free(opers[k].val.str);
            }
        }
    }
    return 1;
}

RMX_EXPORT int RMX_CALL xlAutoClose(void)
{
    return 1;
}

RMX_EXPORT void RMX_CALL xlAutoFree12(LPXLOPER12 x)
{
    rmx_xl_free(x);
}

RMX_EXPORT LPXLOPER12 RMX_CALL xlAddInManagerInfo12(LPXLOPER12 action)
{
    if (action != NULL && (action->xltype & 0xFFFu) == xltypeNum && action->val.num == 1.0) {
        return rmx_make_str("Ricemath Black Hole functions");
    }
    return rmx_make_str("");
}
#endif
