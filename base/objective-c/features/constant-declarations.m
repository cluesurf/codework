#import <Foundation/Foundation.h>

enum { MAX_RETRIES = 3 };

static NSInteger totalAttempts(NSInteger extra) {
    return MAX_RETRIES + extra;
}

int main(void) {
    @autoreleasepool {
        printf("%ld\n", (long)totalAttempts(2));
    }
    return 0;
}
