#import <Foundation/Foundation.h>

static NSInteger countDigits(NSInteger number) {
    NSInteger digits = 0;
    do {
        digits += 1;
        number /= 10;
    } while (number > 0);
    return digits;
}

int main(void) {
    @autoreleasepool {
        printf("%ld %ld\n", (long)countDigits(0), (long)countDigits(4096));
    }
    return 0;
}
