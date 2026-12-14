#import <Foundation/Foundation.h>

typedef NSInteger (^IntClosure)(NSInteger);

static IntClosure makeAdder(NSInteger step) {
    return ^NSInteger(NSInteger value) {
        return value + step;
    };
}

int main(void) {
    @autoreleasepool {
        IntClosure addFive = makeAdder(5);
        printf("%ld %ld\n", (long)addFive(7), (long)makeAdder(10)(3));
    }
    return 0;
}
