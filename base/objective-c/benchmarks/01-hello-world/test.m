#import "code.m"
#include <stdio.h>

#if defined(__has_feature) && __has_feature(objc_arc)
#define OBJC_POOL_BEGIN @autoreleasepool {
#define OBJC_POOL_END }
#else
#define OBJC_POOL_BEGIN { NSAutoreleasePool *_objc_pool = [[NSAutoreleasePool alloc] init];
#define OBJC_POOL_END [_objc_pool drain]; }
#endif

int main(int argc, const char *argv[]) {
    (void)argc;
    (void)argv;
    OBJC_POOL_BEGIN
        printf("%s\n", greeting());
    OBJC_POOL_END
    return 0;
}
