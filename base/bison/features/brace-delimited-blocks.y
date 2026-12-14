%{
#include <stdio.h>
static int clamp(int value, int low, int high) {
    if (value < low) {
        return low;
    } else if (value > high) {
        return high;
    } else {
        return value;
    }
}
%}
%token <int> NUM
%nterm <int> clamped
%%
clamped : NUM ',' NUM ',' NUM { $$ = clamp($1, $3, $5); } ;
%%
