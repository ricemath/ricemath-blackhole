/* Our own declarations of the part of the Excel C API (XLOPER12) that this add-in uses. */
#ifndef RMX_XLCALL_DECL_H
#define RMX_XLCALL_DECL_H

#include <stdint.h>

typedef uint16_t XCHAR;

typedef struct xloper12 {
    union {
        double num;
        XCHAR *str; /* counted string: str[0] is the length in code units */
        int32_t xbool;
        int32_t err;
        int32_t w;
        struct {
            struct xloper12 *lparray;
            int32_t rows;
            int32_t columns;
        } array;
    } val;
    uint32_t xltype;
} XLOPER12, *LPXLOPER12;

#define xltypeNum 0x0001u
#define xltypeStr 0x0002u
#define xltypeBool 0x0004u
#define xltypeErr 0x0010u
#define xltypeMulti 0x0040u
#define xltypeMissing 0x0080u
#define xltypeNil 0x0100u
#define xltypeInt 0x0800u
#define xlbitDLLFree 0x4000u
#define xlbitXLFree 0x8000u

#define xlerrNull 0
#define xlerrDiv0 7
#define xlerrValue 15
#define xlerrRef 23
#define xlerrName 29
#define xlerrNum 36
#define xlerrNA 42

#define xlfRegister 149
#define xlGetName 9 /* with xlSpecial */
#define xlSpecial 0x4000
#define xlFree (0 | xlSpecial)

#endif
