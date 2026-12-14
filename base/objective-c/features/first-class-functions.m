#import <Foundation/Foundation.h>

typedef NSInteger (^IntOperation)(NSInteger);

static NSInteger applyAll(NSArray<IntOperation> *operations, NSInteger start) {
    NSInteger result = start;
    for (IntOperation operation in operations) {
        result = operation(result);
    }
    return result;
}

int main(void) {
    @autoreleasepool {
        IntOperation addOne = ^NSInteger(NSInteger x) { return x + 1; };
        IntOperation square = ^NSInteger(NSInteger x) { return x * x; };
        printf("%ld\n", (long)applyAll(@[addOne, square], 3));
    }
    return 0;
}
