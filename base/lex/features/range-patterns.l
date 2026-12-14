%{
#include <stdio.h>
%}
%%
^(9[0-9]|100)$  { puts("A"); }
^8[0-9]$        { puts("B"); }
^[0-7]?[0-9]$   { puts("C"); }
[ \t\n]+        { /* skip whitespace */ }
%%
int yywrap(void) { return 1; }
