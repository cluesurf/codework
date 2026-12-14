%code requires {
#include <stdint.h>
}
%union {
    float f;
    uint32_t bits;
}
%token <f> FLOAT_LIT
%nterm <bits> ieee_bits
%%
ieee_bits : FLOAT_LIT {
    YYSTYPE v;
    v.f = $1; /* 1.0f overlays bits == 0x3F800000 */
    $$ = v.bits;
} ;
%%
