#import <Foundation/Foundation.h>

int main(void) {
    @autoreleasepool {
        id slot = @10;
        NSInteger sum = [(NSNumber *)slot integerValue] + 5;
        slot = @"ten";
        NSUInteger length = [(NSString *)slot length];
        printf("[%ld, %lu]\n", (long)sum, (unsigned long)length);
    }
    return 0;
}
