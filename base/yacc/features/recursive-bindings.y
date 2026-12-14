%{
static int factorial(int n) {
    return (n <= 1) ? 1 : n * factorial(n - 1);
}
%}
%token NUMBER
%%
fact_list : NUMBER           { $$ = factorial($1); }
          | fact_list '*' NUMBER { $$ = $1 * $3; }
          ;
%%
