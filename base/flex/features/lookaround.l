%option noyywrap
%{
#include <stdio.h>
%}
%x PRICE
%%
"$"                    { BEGIN(PRICE); }
<PRICE>[0-9]+/" USD"   { printf("%s\n", yytext); BEGIN(INITIAL); }
<PRICE>.|\n            { BEGIN(INITIAL); }
.|\n                   ;
%%
