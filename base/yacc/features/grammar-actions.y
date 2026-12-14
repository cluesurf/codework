%{
#include <stdio.h>
%}
%token NUMBER
%%
sum_grammar : NUMBER '+' NUMBER {
                $$ = $1 + $3;
                printf("%d\n", $$);
            }
            ;
%%
