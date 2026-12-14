#import <Foundation/Foundation.h>

/**
 * Doubles the provided integer value.
 *
 * @param number The integer input to double.
 * @return Twice the input integer.
 */
static NSInteger doubleNumber(NSInteger number) {
    return number * 2;
}

int main(void) {
    @autoreleasepool {
        printf("%ld\n", (long)doubleNumber(6));
    }
    return 0;
}
