#import <Foundation/Foundation.h>

static NSInteger applyTwice(NSInteger (^transform)(NSInteger), NSInteger value) {
    return transform(transform(value));
}

int main(void) {
    @autoreleasepool {
        NSInteger added = applyTwice(^NSInteger(NSInteger x) { return x + 3; }, 4);
        NSInteger doubled = applyTwice(^NSInteger(NSInteger x) { return x * 2; }, 3);
        printf("%ld %ld\n", (long)added, (long)doubled);
    }
    return 0;
}
