#import <Foundation/Foundation.h>

int main(void) {
    @autoreleasepool {
        NSString *greeting = @"Hello, \"world\"\n";
        printf("%slength=%lu\n", greeting.UTF8String, (unsigned long)greeting.length);
    }
    return 0;
}
