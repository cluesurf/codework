%{
#include <stdio.h>
static int writeThroughPointer(void) {
    int count = 10;
    int *ptr = &count;
    *ptr = 25;
    return count;
}
%}
%%
ptr   { printf("%d\n", writeThroughPointer()); }
.|\n  { /* skip */ }
%%
int yywrap(void) { return 1; }
