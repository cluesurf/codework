#import <Foundation/Foundation.h>

static NSInteger clamp(NSInteger value, NSInteger low, NSInteger high) {
    if (value < low) {
        return low;
    }
    if (value > high) {
        return high;
    }
    return value;
}

int main(void) {
    @autoreleasepool {
        printf("%ld %ld %ld\n",
               (long)clamp(15, 0, 10),
               (long)clamp(-3, 0, 10),
               (long)clamp(7, 0, 10));
    }
    return 0;
}
