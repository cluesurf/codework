%{
#include <stdint.h>
union FloatBits {
    float f;
    uint32_t bits;
};
%}
%union {
    float f;
    unsigned int bits;
}
%token <f> FLOAT_LIT
%type <bits> raw_bits
%%
raw_bits : FLOAT_LIT {
             union FloatBits fb;
             fb.f = $1;
             $$ = fb.bits; /* 1.0f -> 0x3F800000 */
         }
         ;
%%
