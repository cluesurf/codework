%option noyywrap
%{
#include <stdio.h>
#include <stdlib.h>

// Return twice the input integer
int doubleValue(int n) {
  return 2 * n; // Multiply input by 2
}
%}
%%
[0-9]+    { printf("%d\n", doubleValue(atoi(yytext))); }
[ \t\n]+  ;
%%
