%option noyywrap
%{
#include <stdio.h>
%}
%%
^100$          { puts("perfect"); }
^[89][0-9]$    { puts("strong"); }
^[67][0-9]$    { puts("passing"); }
^[0-9]+$       { puts("retry"); }
\n             ;
%%
