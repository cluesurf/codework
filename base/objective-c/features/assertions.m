#import <Foundation/Foundation.h>

static NSInteger positiveRatio(NSInteger numerator, NSInteger denominator) {
    NSCAssert(denominator > 0, @"denominator must be positive");
    return numerator / denominator;
}

int main(void) {
    @autoreleasepool {
        printf("%ld\n", (long)positiveRatio(10, 2));
        // positiveRatio(10, 0) raises NSInternalInconsistencyException when assertions are active.
    }
    return 0;
}
