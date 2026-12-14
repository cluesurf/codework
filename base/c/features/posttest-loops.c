#include <stdio.h>

static int count_digits(int n) {
    int digits = 0;
    do {
        digits++;
        n /= 10;
    } while (n > 0);
    return digits;
}

int main(void) {
    printf("%d %d\n", count_digits(0), count_digits(4096));
    return 0;
}
