%{
#include <stdio.h>
#include <stdlib.h>
static int clamp(int value, int low, int high) {
    if (value < low) {
        return low;
    }
    if (value > high) {
        return high;
    }
    return value;
}
%}
%%
-?[0-9]+  { printf("%d\n", clamp(atoi(yytext), 0, 100)); }
[ \t\n]+  { /* skip whitespace */ }
%%
int yywrap(void) { return 1; }
