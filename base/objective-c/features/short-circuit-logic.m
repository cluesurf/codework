#import <Foundation/Foundation.h>

static NSInteger probeCount = 0;

static BOOL safeDivides(NSInteger divisor, NSInteger dividend) {
    return divisor != 0 && (dividend % divisor == 0);
}

static BOOL probeSideEffect(void) {
    probeCount += 1;
    return YES;
}

int main(void) {
    @autoreleasepool {
        BOOL divides = safeDivides(0, 10);
        BOOL skipped = YES || probeSideEffect();
        printf("divides=%s skipped=%s probes=%ld\n",
               divides ? "YES" : "NO", skipped ? "YES" : "NO", (long)probeCount);
    }
    return 0;
}
