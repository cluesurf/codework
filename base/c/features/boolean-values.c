#include <stdbool.h>
#include <stdio.h>

int main(void) {
    bool isReady = true;
    bool hasError = false;
    bool canStart = isReady && !hasError;
    bool blocked = !isReady || hasError;
    bool fromInteger = 1; // C converts non-zero integers to true (1).

    printf("canStart=%d blocked=%d fromInteger=%d\n", canStart, blocked, fromInteger);
    return 0;
}
