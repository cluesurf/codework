%code {
#include <stdio.h>
int yylex(void);
void yyerror(const char *msg) { fprintf(stderr, "%s\n", msg); }
}
%token <int> INT
%nterm <int> sum_grammar
%%
/* Action runs automatically bottom-up when INT '+' INT reduces */
sum_grammar : INT '+' INT { $$ = $1 + $3; printf("%d\n", $$); } ;
%%
