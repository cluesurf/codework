#import <Foundation/Foundation.h>

static NSInteger sumNonZero(NSArray<NSNumber *> *items) {
    NSInteger total = 0;
    for (NSNumber *item in items) {
        NSInteger value = item.integerValue;
        if (value == 0) {
            ;
        } else {
            total += value;
        }
    }
    return total;
}

int main(void) {
    @autoreleasepool {
        printf("%ld %ld\n",
               (long)sumNonZero(@[@0, @4, @0, @6]),
               (long)sumNonZero(@[@0, @0]));
    }
    return 0;
}
