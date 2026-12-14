%{
#include <stdio.h>
int yylex(void) { return 0; }
void yyerror(const char *s) { (void)s; }
%}
%%
start : /* empty */ { puts("Hello, Ada!"); }
      ;
%%
int main(void) { return yyparse(); }
