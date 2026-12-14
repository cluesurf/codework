%{
#include <stdio.h>
static void greet(const char *name) {
    printf("Hello, %s!\n", name);
}
%}
%%
[A-Za-z]+  { greet(yytext); }
[ \t\n]+   { /* skip */ }
%%
int yywrap(void) { return 1; }
/* Transpile to C: lex -o greet.c greet.l && cc greet.c -o greet */
