#include <stdio.h>

static int computeContinuedTotal(void) {
    int total = 10 \
        + 20 \
        + 30;
    return total;
}

int main(void) {
    printf("%d\n", computeContinuedTotal());
    return 0;
}
