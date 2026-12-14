#import <Foundation/Foundation.h>
#include <stdint.h>
#include <stdlib.h>
#include <string.h>

typedef struct {
    uint64_t count;
    uint64_t lastPrime;
    uint64_t sum;
    BOOL ok;
} SieveResult;

static SieveResult sievePrimes(long long limit) {
    SieveResult result = {0, 0, 0, YES};
    if (limit < 2) {
        return result;
    }

    size_t n = (size_t)limit;
    uint8_t *isPrime = (uint8_t *)malloc(n + 1);
    if (!isPrime) {
        result.ok = NO;
        return result;
    }

    memset(isPrime, 1, n + 1);
    isPrime[0] = 0;
    isPrime[1] = 0;

    for (size_t p = 2; p * p <= n; p++) {
        if (isPrime[p]) {
            for (size_t m = p * p; m <= n; m += p) {
                isPrime[m] = 0;
            }
        }
    }

    for (size_t i = 2; i <= n; i++) {
        if (isPrime[i]) {
            result.count++;
            result.lastPrime = (uint64_t)i;
            result.sum += (uint64_t)i;
        }
    }

    free(isPrime);
    return result;
}
