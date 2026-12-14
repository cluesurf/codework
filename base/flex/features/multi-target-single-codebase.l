%option noyywrap
%{
#include <stdio.h>
#ifdef __cplusplus
#include <string>
static std::string greet(const std::string &name) { return "Hello, " + name + "!"; }
#else
static void greet_c(const char *name) { printf("Hello, %s!\n", name); }
#endif
%}
%%
[A-Za-z]+ {
#ifdef __cplusplus
  printf("%s\n", greet(yytext).c_str());
#else
  greet_c(yytext);
#endif
}
[ \t\n]+ ;
%%
