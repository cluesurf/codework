%{
#include <stdio.h>
%}
%x AFTER_DOLLAR
%%
\$                            { BEGIN(AFTER_DOLLAR); }
<AFTER_DOLLAR>[0-9]+/" USD"   { printf("%s\n", yytext); BEGIN(INITIAL); }
<AFTER_DOLLAR>.|\n            { BEGIN(INITIAL); }
.|\n                          { /* skip */ }
%%
int yywrap(void) { return 1; }
