%code {
#include <stdio.h>
static int base = 10;
static int addBase(int x) { return x + base; }
}
%token <int> NUM
%nterm <int> result
%%
result : NUM {
    int base = 100;
    $$ = addBase($1); /* resolves static base = 10 -> 15 for NUM=5 */
} ;
%%
