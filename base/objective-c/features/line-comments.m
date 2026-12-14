#import <Foundation/Foundation.h>

// Doubles an integer by multiplying by two.
static NSInteger doubleValue(NSInteger number) {
    return number * 2; // Scale the input by 2.
}

int main(void) {
    @autoreleasepool {
        printf("%ld %ld\n", (long)doubleValue(6), (long)doubleValue(-3));
    }
    return 0;
}
