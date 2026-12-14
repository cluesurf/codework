%locations
%code {
#include <stdio.h>
static void logHere(char *buf, size_t n, int tok_line) {
    snprintf(buf, n, "%s:%d (token line %d)", __FILE__, __LINE__, tok_line);
}
}
%token PING
%%
entry : PING {
    char loc[128];
    logHere(loc, sizeof(loc), @1.first_line);
    puts(loc);
} ;
%%
