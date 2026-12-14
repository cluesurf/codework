%option noyywrap
%{
#include <stdio.h>

int lineTotal(int unitPrice, int quantity) {
  return unitPrice * quantity;
}
%}
%%
"total"  { printf("%d\n", lineTotal(15, 3)); }
.|\n     ;
%%
