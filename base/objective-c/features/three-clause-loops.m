#import <Foundation/Foundation.h>

static NSInteger sumPowersBelow(NSInteger limit) {
    NSInteger total = 0;
    for (NSInteger value = 1; value < limit; value *= 2) {
        total += value;
    }
    return total;
}

int main(void) {
    @autoreleasepool {
        printf("%ld %ld\n", (long)sumPowersBelow(100), (long)sumPowersBelow(10));
    }
    return 0;
}
