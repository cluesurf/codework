%{
#include <stdio.h>
%}
%x PARSE_IPV4 ACCEPT
%%
<INITIAL>"0x0800"           { puts("Ethernet -> IPv4"); BEGIN(PARSE_IPV4); }
<INITIAL>0x[0-9a-fA-F]{4}   { puts("Ethernet -> accept"); BEGIN(ACCEPT); }
<PARSE_IPV4>[0-9.]+         { printf("IPv4: %s\n", yytext); BEGIN(ACCEPT); }
<ACCEPT>\n                  { puts("accepted"); BEGIN(INITIAL); }
[ \t]+                      { /* skip */ }
%%
int yywrap(void) { return 1; }
