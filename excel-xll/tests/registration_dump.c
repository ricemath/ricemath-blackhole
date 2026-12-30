/* Writes the registration records (symbol, Excel name, type text, argument text), one tab-separated line each. */
#include <stdio.h>
#include "rmx.h"

int main(void)
{
    for (int i = 0; i < rmx_reg_count(); i++) {
        rmx_reg r;
        if (rmx_reg_get(i, &r) != 0) {
            return 1;
        }
        printf("%s\t%s\t%s\t%s\n", r.symbol, r.excel_name, r.type_text, r.args_text);
    }
    return 0;
}
