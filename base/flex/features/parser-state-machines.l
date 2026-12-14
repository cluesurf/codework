%option noyywrap
%{
#include <stdio.h>
%}
%x PARSE_IPV4
%%
<INITIAL>"0x0800"   { BEGIN(PARSE_IPV4); }
<INITIAL>"0x"[0-9a-fA-F]+  { puts("accept"); }
<PARSE_IPV4>[0-9]+(\.[0-9]+){3} {
  printf("ipv4:%s accept\n", yytext);
  BEGIN(INITIAL);
}
[ \t\n]+  ;
%%
