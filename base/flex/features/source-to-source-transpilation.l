%option noyywrap
%{
#include <stdio.h>

void greet(const char *name) {
  printf("Hello, %s!\n", name);
}
%}
%%
[A-Za-z]+  { greet(yytext); }
[ \t\n]+   ;
%%
int main(void) {
  greet("Ada");
  return 0;
}
