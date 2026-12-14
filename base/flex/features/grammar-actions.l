%option noyywrap
%{
#include <stdio.h>
#include <stdlib.h>
static int leftVal = 0;
static int hasLeft = 0;
%}
%%
[0-9]+ {
  int n = atoi(yytext);
  if (!hasLeft) { leftVal = n; hasLeft = 1; }
  else { printf("%d\n", leftVal + n); hasLeft = 0; }
}
"+"     ;
[ \t\n]+ ;
%%
