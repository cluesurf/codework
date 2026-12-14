#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

typedef struct {
    uint64_t count;
    uint64_t last_prime;
    uint64_t sum;
} SieveResult;

static int sieve_primes(long long limit, SieveResult *out) {
    out->count = 0;
    out->last_prime = 0;
    out->sum = 0;

    if (limit < 2) {
        return 0;
    }

    size_t n = (size_t)limit;
    uint8_t *is_prime = (uint8_t *)malloc(n + 1);
    if (!is_prime) {
        return -1;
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

    free(is_prime);
    out->count = count;
    out->last_prime = last_prime;
    out->sum = sum;
    return 0;
}
