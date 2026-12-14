#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

static NSString * _Nullable findCity(NSString *code) {
    return [code isEqualToString:@"BKY"] ? @"Berkeley" : nil;
}

static NSString *cityOrUnknown(NSString *code) {
    return findCity(code) ?: @"unknown";
}

NS_ASSUME_NONNULL_END

int main(void) {
    @autoreleasepool {
        printf("%s %s\n",
               cityOrUnknown(@"BKY").UTF8String,
               cityOrUnknown(@"ZZZ").UTF8String);
    }
    return 0;
}
