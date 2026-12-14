#include <stdchecked.h>
#include <stdio.h>

int main(void) {
    int primes _Checked[5] = { 2, 3, 5, 7, 11 };
    size_t len = sizeof(primes) / sizeof(primes[0]);
    printf("(%zu, %d, %d)\n", len, primes[0], primes[len - 1]);
    return 0;
}
