%language "c"
%code {
#include <stdio.h>
static void greet(const char *name, char *out, size_t n) {
    snprintf(out, n, "Hello, %s!", name);
}
}
%token NAME
%%
/* bison -o greet.c greet.y emits readable standalone C source */
start : NAME {
    char msg[64];
    greet("Ada", msg, sizeof(msg));
    puts(msg);
} ;
%%
