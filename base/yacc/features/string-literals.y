%{
#include <string.h>
static const char *greeting = "Hello, \"world\"\n";
%}
%token GREET
%%
msg : GREET { $$ = (int)strlen(greeting); }
    ;
%%
