#import "code.m"
#include <stdio.h>

int main(int argc, const char *argv[]) {
    @autoreleasepool {
        long long limit = 1000000;
        if (argc > 1) {
            limit = strtoll(argv[1], NULL, 10);
        }

        SieveResult result = sievePrimes(limit);
        if (!result.ok) {
            fprintf(stderr, "Allocation failed\n");
            return 1;
        }

        printf("%llu %llu %llu\n",
               (unsigned long long)result.count,
               (unsigned long long)result.lastPrime,
               (unsigned long long)result.sum);
    }
    return 0;
}
