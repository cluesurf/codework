%option noyywrap
%{
#include <stdio.h>

int addFast(int a, int b) {
  return a + b;
}
%}
%%
[0-9]+[ ]+[0-9]+ {
  int a = 0, b = 0;
  sscanf(yytext, "%d %d", &a, &b);
  printf("%d\n", addFast(a, b));
}
%%
