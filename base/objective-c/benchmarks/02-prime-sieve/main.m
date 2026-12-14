#import <Foundation/Foundation.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

int main(int argc, const char *argv[]) {
    @autoreleasepool {
        long long limit = 1000000;
        if (argc > 1) {
            limit = strtoll(argv[1], NULL, 10);
        }

        if (limit < 2) {
            printf("0 0 0\n");
            return 0;
        }

        size_t n = (size_t)limit;
        uint8_t *isPrime = (uint8_t *)malloc(n + 1);
        if (!isPrime) {
            fprintf(stderr, "Allocation failed\n");
            return 1;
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

        uint64_t count = 0;
        uint64_t lastPrime = 0;
        uint64_t sum = 0;

        for (size_t i = 2; i <= n; i++) {
            if (isPrime[i]) {
                count++;
                lastPrime = (uint64_t)i;
                sum += (uint64_t)i;
            }
        }

        printf("%llu %llu %llu\n",
               (unsigned long long)count,
               (unsigned long long)lastPrime,
               (unsigned long long)sum);
        free(isPrime);
    }
    return 0;
}
