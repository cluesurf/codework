#import <Foundation/Foundation.h>

static NSInteger readAt(NSArray<NSNumber *> *numbers, NSUInteger index) {
    return numbers[index].integerValue;
}

int main(void) {
    @autoreleasepool {
        NSArray<NSNumber *> *numbers = @[@10, @20, @30];
        printf("%ld ", (long)readAt(numbers, 2));
        @try {
            readAt(numbers, 5);
        } @catch (NSException *exception) {
            printf("%s\n", exception.name.UTF8String);
        }
    }
    return 0;
}
