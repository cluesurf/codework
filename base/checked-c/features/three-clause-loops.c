#include <stdchecked.h>
#include <stdio.h>

int sum_powers_of_two(void) _Checked {
    int total = 0;
    for (int x = 1; x < 100; x *= 2) {
        total += x;
    }
    return total;
}

int main(void) {
    printf("%d\n", sum_powers_of_two());
    return 0;
}
