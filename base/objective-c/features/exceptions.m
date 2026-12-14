#import <Foundation/Foundation.h>

static NSInteger parsePositive(NSString *text) {
    NSInteger value = text.integerValue;
    if (value <= 0) {
        @throw [NSException exceptionWithName:@"InvalidNumberException"
                                       reason:@"value must be positive"
                                     userInfo:nil];
    }
    return value;
}

static NSInteger safePositive(NSString *text) {
    @try {
        return parsePositive(text);
    } @catch (NSException *exception) {
        return 0;
    }
}

int main(void) {
    @autoreleasepool {
        printf("%ld %ld\n", (long)safePositive(@"12"), (long)safePositive(@"-4"));
    }
    return 0;
}
