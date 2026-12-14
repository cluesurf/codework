%option noyywrap
%{
#include <stdio.h>
#include <wchar.h>

void inspectChars(void) {
  char letter = 'A';
  wchar_t omega = L'\u03A9';
  printf("A=%d Omega=%d\n", (int)letter, (int)omega);
}
%}
%%
A     { inspectChars(); }
.|\n  ;
%%
