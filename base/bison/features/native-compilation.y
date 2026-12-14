%code {
#include <stdio.h>
int yylex(void) { return 0; }
void yyerror(const char *s) { fprintf(stderr, "%s\n", s); }
}
%%
start : %empty { puts("Hello, Ada!"); } ;
%%
int main(void) {
    return yyparse();
}
