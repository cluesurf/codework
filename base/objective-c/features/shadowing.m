#import <Foundation/Foundation.h>

int main(void) {
    @autoreleasepool {
        NSString *value = @"42";
        NSInteger parsed = value.integerValue;
        {
            NSInteger value = parsed;
            NSInteger doubled = value * 2;
            {
                NSInteger value = doubled;
                printf("%ld\n", (long)value);
            }
        }
    }
    return 0;
}
