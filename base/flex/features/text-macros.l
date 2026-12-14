%option noyywrap
%{
#include <stdio.h>
#define MAX_VALUE(a, b) (((a) > (b)) ? (a) : (b))
%}
DIGIT  [0-9]
%%
"eval" {
  printf("%d %d\n", MAX_VALUE(10, 25), MAX_VALUE(3 + 4, 6));
}
{DIGIT}+  ;
.|\n      ;
%%
