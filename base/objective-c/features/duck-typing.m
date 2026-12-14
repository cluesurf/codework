#import <Foundation/Foundation.h>

@interface Dog : NSObject
- (NSString *)speak;
@end
@implementation Dog
- (NSString *)speak { return @"woof"; }
@end

@interface Robot : NSObject
- (NSString *)speak;
@end
@implementation Robot
- (NSString *)speak { return @"beep"; }
@end

static NSString *announce(id speaker) {
    return [speaker speak];
}

int main(void) {
    @autoreleasepool {
        printf("%s %s\n",
               announce([Dog new]).UTF8String,
               announce([Robot new]).UTF8String);
    }
    return 0;
}
