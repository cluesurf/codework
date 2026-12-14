%option noyywrap
%{
#include <stdio.h>

static int base = 10;

int addBase(int x) {
  return x + base;
}

int runCheck(void) {
  int base = 100;
  return addBase(5);
}
%}
%%
"run"  { printf("%d\n", runCheck()); }
.|\n   ;
%%
