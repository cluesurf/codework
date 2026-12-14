#import "code.m"
#include <stdio.h>

#if defined(__has_feature) && __has_feature(objc_arc)
#define OBJC_POOL_BEGIN @autoreleasepool {
#define OBJC_POOL_END }
#else
#define OBJC_POOL_BEGIN { NSAutoreleasePool *_objc_pool = [[NSAutoreleasePool alloc] init];
#define OBJC_POOL_END [_objc_pool drain]; }
#endif

int main(int argc, const char *argv[]) {
    OBJC_POOL_BEGIN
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
    OBJC_POOL_END
    return 0;
}
