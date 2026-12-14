%{
#include <stdio.h>
#include <wchar.h>
%}
%%
check  {
    char letter = 'A';
    wchar_t omega = L'\u03A9';
    printf("A=%d omega=%u\n", (int)letter, (unsigned)omega);
}
.|\n   { /* skip */ }
%%
int yywrap(void) { return 1; }
