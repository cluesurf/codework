#include <stdchecked.h>
#include <stdio.h>

int count_digits(int n) _Checked {
    int digits = 0;
    do {
        n /= 10;
        digits += 1;
    } while (n != 0);
    return digits;
}

int main(void) {
    printf("%d %d\n", count_digits(0), count_digits(4096));
    return 0;
}
