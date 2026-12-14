#import <Foundation/Foundation.h>

static NSInteger sumPositive(NSArray<NSNumber *> *items) {
    NSInteger total = 0;
    for (NSNumber *item in items) {
        NSInteger value = item.integerValue;
        if (value < 0) {
            continue;
        }
        total += value;
    }
    return total;
}

int main(void) {
    @autoreleasepool {
        printf("%ld %ld\n",
               (long)sumPositive(@[@3, @-1, @4, @-2, @5]),
               (long)sumPositive(@[@-5, @-1]));
    }
    return 0;
}
