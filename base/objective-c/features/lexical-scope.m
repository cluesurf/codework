#import <Foundation/Foundation.h>

static const NSInteger base = 10;

static NSInteger addBase(NSInteger value) {
    return value + base;
}

static NSInteger invokeWithLocalBase(void) {
    NSInteger base = 100;
    (void)base;
    return addBase(5);
}

int main(void) {
    @autoreleasepool {
        printf("%ld\n", (long)invokeWithLocalBase());
    }
    return 0;
}
