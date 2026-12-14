#include <stdchecked.h>
#include <stdio.h>

#define SHOW_EXPR(expr) printf("%s = %d\n", #expr, (expr))

int main(void) {
    SHOW_EXPR(2 + 3);
    return 0;
}
