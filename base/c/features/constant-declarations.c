#include <stdio.h>

enum { MAX_RETRIES = 3 };

_Static_assert(MAX_RETRIES == 3, "MAX_RETRIES must be a compile-time constant");

static int totalAttempts(int extra) {
    return MAX_RETRIES + extra;
}

int main(void) {
    printf("%d\n", totalAttempts(2));
    return 0;
}
