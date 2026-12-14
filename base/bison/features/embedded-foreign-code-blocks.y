%code top {
#include <stdio.h>
}
%code {
static int addFast(int a, int b) {
    return a + b;
}
}
%token <int> NUM
%nterm <int> sum
%%
sum : NUM '+' NUM { $$ = addFast($1, $3); } ;
%%
