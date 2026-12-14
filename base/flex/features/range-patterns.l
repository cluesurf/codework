%option noyywrap
%{
#include <stdio.h>
%}
%%
^(100|9[0-9])$       { puts("A"); }
^8[0-9]$             { puts("B"); }
^([0-7]?[0-9])$      { puts("C"); }
\n                   ;
%%
