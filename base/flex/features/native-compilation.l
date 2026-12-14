%option noyywrap
%{
#include <stdio.h>
%}
%%
.|\n  ;
%%
int main(void) {
  puts("Hello, Ada!");
  return 0;
}
