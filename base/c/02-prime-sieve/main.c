#include <inttypes.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

int main(int argc, char **argv) {
    long long limit = 1000000;
    if (argc > 1) {
        limit = strtoll(argv[1], NULL, 10);
    }

    if (limit < 2) {
        puts("0 0 0");
        return 0;
    }

    size_t n = (size_t)limit;
    uint8_t *is_prime = (uint8_t *)malloc(n + 1);
    if (!is_prime) {
        fprintf(stderr, "Allocation failed\n");
        return 1;
    }

    memset(is_prime, 1, n + 1);
    is_prime[0] = 0;
    is_prime[1] = 0;

    for (size_t p = 2; p * p <= n; p++) {
        if (is_prime[p]) {
            for (size_t m = p * p; m <= n; m += p) {
                is_prime[m] = 0;
            }
        }
    }

    uint64_t count = 0;
    uint64_t last_prime = 0;
    uint64_t sum = 0;

    for (size_t i = 2; i <= n; i++) {
        if (is_prime[i]) {
            count++;
            last_prime = (uint64_t)i;
            sum += (uint64_t)i;
        }
    }

    printf("%" PRIu64 " %" PRIu64 " %" PRIu64 "\n", count, last_prime, sum);
    free(is_prime);
    return 0;
}
