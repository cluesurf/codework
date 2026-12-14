#include <stdio.h>

// Double the input integer and return the scaled result.
static int doubleValue(int value) {
    return value * 2; // Multiply value by 2.
}

int main(void) {
    printf("%d %d\n", doubleValue(6), doubleValue(-3));
    return 0;
}
