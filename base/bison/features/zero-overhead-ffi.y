%code {
#include <math.h>
#include <stdio.h>
}
%union { double dval; }
%token <dval> NUM
%nterm <dval> dist
%%
/* Direct C call instruction to libm hypot(3.0, 4.0) -> 5.0 */
dist : NUM ',' NUM { $$ = hypot($1, $3); } ;
%%
