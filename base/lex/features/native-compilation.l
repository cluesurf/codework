%{
#include <stdio.h>
%}
%%
.|\n  { /* consume input */ }
%%
int yywrap(void) { return 1; }
int main(void) {
    puts("Hello, Ada!");
    return 0;
}
