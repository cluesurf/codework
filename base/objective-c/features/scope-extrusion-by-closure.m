#import <Foundation/Foundation.h>

typedef NSInteger (^AdderBlock)(NSInteger);

static AdderBlock makeAdder(NSInteger offset) {
    return ^NSInteger(NSInteger value) {
        return value + offset;
    };
}

int main(void) {
    @autoreleasepool {
        AdderBlock addSeven = makeAdder(7);
        AdderBlock addTen = makeAdder(10);
        printf("%ld %ld\n", (long)addSeven(5), (long)addTen(5));
    }
    return 0;
}
