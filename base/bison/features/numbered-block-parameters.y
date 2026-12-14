%code {
#include <string.h>
typedef struct { const char *key; int val; } Pair;
}
%union { int ival; const char *sval; Pair pair; }
%token <ival> NUM
%token <sval> STR
%nterm <ival> shifted
%nterm <pair> pair_item
%%
/* $1, $2, $3 bind positional RHS symbols without a parameter list */
shifted   : NUM { $$ = $1 + 5; /* 10,20,30 -> 15,25,35 */ } ;
pair_item : '[' STR ',' NUM ']' { $$.key = $2; $$.val = $4; } ;
%%
