#import <Foundation/Foundation.h>

static NSInteger firstEven(NSArray<NSNumber *> *numbers) {
    for (NSNumber *item in numbers) {
        NSInteger value = item.integerValue;
        if (value % 2 == 0) {
            return value;
        }
    }
    return -1;
}

int main(void) {
    @autoreleasepool {
        printf("%ld %ld\n",
               (long)firstEven(@[@1, @3, @8, @10]),
               (long)firstEven(@[@1, @3, @5]));
    }
    return 0;
}
