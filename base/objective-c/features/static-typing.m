#import <Foundation/Foundation.h>

static NSInteger lineTotal(NSInteger unitPrice, NSInteger quantity) {
    return unitPrice * quantity;
}

int main(void) {
    @autoreleasepool {
        NSInteger total = lineTotal(15, 3);
        printf("%ld\n", (long)total);
    }
    return 0;
}
