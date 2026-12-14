%code {
#include <stdio.h>
#include <string.h>
static int check_greeting(void) {
    const char *greeting = "Hello, \"world\"\n";
    size_t len = strlen(greeting);
    return len > 0 && greeting[len - 1] == '\n';
}
}
%token GREET "greeting"
%%
doc : GREET { printf("valid=%d\n", check_greeting()); } ;
%%
