#import <Foundation/Foundation.h>

static NSString *platformSeparator(void) {
#if defined(_WIN32)
    return @"\\";
#else
    return @"/";
#endif
}

int main(void) {
    @autoreleasepool {
        printf("%s\n", platformSeparator().UTF8String);
    }
    return 0;
}
