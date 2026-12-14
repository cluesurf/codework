#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

static NSString * _Nullable findNick(NSInteger identifier) {
    return identifier == 1 ? @"ada" : nil;
}

static NSUInteger nickLength(NSInteger identifier) {
    NSString * _Nullable nickname = findNick(identifier);
    return nickname != nil ? nickname.length : 0;
}

NS_ASSUME_NONNULL_END

int main(void) {
    @autoreleasepool {
        printf("%lu %lu\n", (unsigned long)nickLength(1), (unsigned long)nickLength(9));
    }
    return 0;
}
