%{
#include <math.h>
#include <stdio.h>
%}
%%
hypot  { printf("%.1f\n", hypot(3.0, 4.0)); }
.|\n   { /* skip */ }
%%
int yywrap(void) { return 1; }
/* Direct C call compiled with: cc lex.yy.c -lm -o calc */
