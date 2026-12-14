%option noyywrap
%{
#include <stdio.h>

const char *platform_sep(void) {
#ifdef _WIN32
  return "\\";
#else
  return "/";
#endif
}
%}
%%
"sep"  { puts(platform_sep()); }
.|\n   ;
%%
