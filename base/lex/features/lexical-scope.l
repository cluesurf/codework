%{
#include <stdio.h>
static int base = 10;
static int addBase(int x) {
    return x + base;
}
static int caller(void) {
    int base = 100;
    (void)base;
    return addBase(5);
}
%}
%%
run   { printf("%d\n", caller()); }
.|\n  { /* skip */ }
%%
int yywrap(void) { return 1; }
