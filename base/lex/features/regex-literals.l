%{
#include <stdio.h>
%}
SEMVER  [0-9]+\.[0-9]+\.[0-9]+
%%
^{SEMVER}$  { printf("true: %s\n", yytext); }
^[^\n]+$    { printf("false: %s\n", yytext); }
\n          { /* advance line */ }
%%
int yywrap(void) { return 1; }
