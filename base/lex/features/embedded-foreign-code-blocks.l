%{
#include <stdio.h>
static int addFast(int a, int b) {
    return a + b;
}
%}
%%
add   { printf("%d\n", addFast(19, 23)); }
.|\n  { /* ignore other characters */ }
%%
int yywrap(void) { return 1; }
