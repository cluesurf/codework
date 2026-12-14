// C23 supports single-quote digit separators (compile with -std=c23).
#include <stdbool.h>
#include <stdio.h>

int main(void) {
#if defined(__STDC_VERSION__) && __STDC_VERSION__ >= 202311L
    int million = 1'000'000;
#else
    int million = 1000000;
#endif
    bool matches = (million == 1000000);
    printf("%d (%s)\n", million, matches ? "true" : "false");
    return 0;
}
