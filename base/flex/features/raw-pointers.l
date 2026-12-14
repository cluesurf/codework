%option noyywrap
%{
#include <stdio.h>

int writeViaPointer(void) {
  int count = 10;
  int *ptr = &count;
  *ptr = 25;
  return count;
}
%}
%%
"ptr"  { printf("%d\n", writeViaPointer()); }
.|\n   ;
%%
