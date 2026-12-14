%{
#include <stdio.h>
static int left = 0;
static int right = 0;
%}
%%
[0-9]+[ ]*\+[ ]*[0-9]+  {
    sscanf(yytext, "%d + %d", &left, &right);
    printf("%d\n", left + right);
}
[ \t\n]+                { /* skip whitespace */ }
%%
int yywrap(void) { return 1; }
