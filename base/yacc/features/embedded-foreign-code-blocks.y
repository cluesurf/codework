%{
#include <stdio.h>
static int add_fast(int a, int b) {
    return a + b;
}
%}
%token NUMBER
%%
sum : NUMBER '+' NUMBER { $$ = add_fast($1, $3); }
    ;
%%
