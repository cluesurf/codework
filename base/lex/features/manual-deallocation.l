%{
#include <stdio.h>
#include <stdlib.h>
static int sumAndFree(void) {
    int *values = (int *)malloc(4 * sizeof(int));
    int total = 0;
    values[0] = 5; values[1] = 10; values[2] = 15; values[3] = 20;
    for (int i = 0; i < 4; i++) total += values[i];
    free(values);
    values = NULL;
    return total;
}
%}
%%
sum   { printf("%d\n", sumAndFree()); }
.|\n  { /* skip */ }
%%
int yywrap(void) { return 1; }
