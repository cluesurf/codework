%{
/* Transpiled by yacc into y.tab.c */
#include <stdio.h>
static const char *greet(const char *name) {
    static char buf[64];
    snprintf(buf, sizeof(buf), "Hello, %s!", name);
    return buf;
}
%}
%union { const char *str; }
%token <str> NAME
%type <str> call
%%
call : NAME { $$ = greet($1); }
     ;
%%
