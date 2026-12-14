%token NUMBER
%%
/* Positional $1..$3 action parameters bind RHS symbols without parameter lists */
shifted : NUMBER            { $$ = $1 + 5; }
        | NUMBER ',' NUMBER { $$ = ($1 < $3) ? $1 : $3; }
        ;
%%
