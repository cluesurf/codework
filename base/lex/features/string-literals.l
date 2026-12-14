%{
#include <stdio.h>
#include <string.h>
static const char *greeting = "Hello, \"world\"\n";
%}
%%
"Hello, \"world\""  { printf("len=%zu %s", strlen(greeting), greeting); }
.|\n                { /* skip */ }
%%
int yywrap(void) { return 1; }
