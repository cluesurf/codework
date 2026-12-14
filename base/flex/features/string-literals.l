%option noyywrap
%{
#include <stdio.h>
#include <string.h>

static const char *greeting = "Hello, \"world\"\n";
%}
%%
"Hello, \"world\"\n" {
  size_t len = strlen(greeting);
  printf("matched len=%zu ends_lf=%d\n", len, greeting[len - 1] == '\n');
}
.|\n  ;
%%
