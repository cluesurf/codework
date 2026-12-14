%code {
#include <stdio.h>
}
%union { int *ptr; int val; }
%token SET
%nterm <val> updated
%%
updated : SET {
    int count = 10;
    int *ptr = &count;
    *ptr = 25;
    $$ = count; /* yields 25 */
} ;
%%
