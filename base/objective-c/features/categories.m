#import <Foundation/Foundation.h>

@interface NSString (Formatting)
- (NSString *)shouted;
@end

@implementation NSString (Formatting)
- (NSString *)shouted {
    return [self.uppercaseString stringByAppendingString:@"!"];
}
@end

int main(void) {
    @autoreleasepool {
        printf("%s %s\n", [@"hello" shouted].UTF8String, [@"ready" shouted].UTF8String);
    }
    return 0;
}
