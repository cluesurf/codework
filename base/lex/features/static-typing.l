%{
#include <stdio.h>
static int lineTotal(int unitPrice, int quantity) {
    return unitPrice * quantity;
}
%}
%%
total  { printf("%d\n", lineTotal(15, 3)); }
.|\n   { /* skip */ }
%%
int yywrap(void) { return 1; }
