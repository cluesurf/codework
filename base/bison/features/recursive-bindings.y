%code {
static int factorial(int n) {
    return (n <= 1) ? 1 : n * factorial(n - 1);
}
}
%token <int> NUM
%nterm <int> expr
%%
/* Recursive grammar rule plus recursive helper: factorial(5) == 120 */
expr : NUM '!' { $$ = factorial($1); }
     | expr '+' NUM { $$ = $1 + $3; }
     ;
%%
