%{
#include <math.h>
%}
%union { double dval; }
%token <dval> DOUBLE
%type <dval> dist
%%
/* Direct C ABI call to libm hypot(3.0, 4.0) -> 5.0 */
dist : DOUBLE ',' DOUBLE { $$ = hypot($1, $3); }
     ;
%%
