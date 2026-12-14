%option noyywrap
%{
#include <math.h>
#include <stdio.h>
%}
%%
"hypot"  { printf("%.1f\n", hypot(3.0, 4.0)); }
.|\n     ;
%%
