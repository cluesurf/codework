#import <Foundation/Foundation.h>
#import <CoreFoundation/CoreFoundation.h>

static CFIndex bridgedLength(NSString *text) {
    CFStringRef coreString = (__bridge CFStringRef)text;
    return CFStringGetLength(coreString);
}

static NSString *bridgedUpper(NSString *text) {
    CFMutableStringRef mutableCore = CFStringCreateMutableCopy(kCFAllocatorDefault, 0, (__bridge CFStringRef)text);
    CFStringUppercase(mutableCore, NULL);
    return CFBridgingRelease(mutableCore);
}

int main(void) {
    @autoreleasepool {
        printf("%ld %s\n", (long)bridgedLength(@"hello"), bridgedUpper(@"hello").UTF8String);
    }
    return 0;
}
