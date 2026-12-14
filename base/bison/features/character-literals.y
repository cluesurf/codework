%code {
#include <stdint.h>
#include <stdio.h>
static void inspect_chars(void) {
    char32_t letter = U'A';
    char32_t omega  = U'\u03A9';
    printf("%u %u\n", (unsigned)letter, (unsigned)omega);
}
}
%token END
%%
start : 'A' END { inspect_chars(); } ;
%%
