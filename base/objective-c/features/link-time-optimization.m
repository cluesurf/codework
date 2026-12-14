// Build across units with LTO: clang -O2 -flto -fobjc-arc -framework Foundation math_unit.m main_unit.m -o app
#import <Foundation/Foundation.h>

extern NSInteger doubleValue(NSInteger value);

NSInteger doubleValue(NSInteger value) {
    return value * 2;
}

int main(void) {
    @autoreleasepool {
        printf("%ld\n", (long)doubleValue(21));
    }
    return 0;
}
