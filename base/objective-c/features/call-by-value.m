#import <Foundation/Foundation.h>

static NSInteger addTenLocally(NSInteger amount) {
    amount = amount + 10;
    return amount;
}

int main(void) {
    @autoreleasepool {
        NSInteger price = 50;
        NSInteger updated = addTenLocally(price);
        printf("returned=%ld price=%ld\n", (long)updated, (long)price);
    }
    return 0;
}
