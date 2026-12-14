%option noyywrap
%{
#include <stdio.h>
%}
SEMVER  [0-9]+\.[0-9]+\.[0-9]+
%%
^{SEMVER}$  { printf("%s -> true\n", yytext); }
^[^\n]+$    { printf("%s -> false\n", yytext); }
\n          ;
%%
