#import <Foundation/Foundation.h>

@protocol Greeter <NSObject>
- (NSString *)greet:(NSString *)name;
@end

@interface FriendlyGreeter : NSObject <Greeter>
@end

@implementation FriendlyGreeter
- (NSString *)greet:(NSString *)name {
    return [NSString stringWithFormat:@"Hello, %@!", name];
}
@end

int main(void) {
    @autoreleasepool {
        id<Greeter> greeter = [[FriendlyGreeter alloc] init];
        printf("%s\n", [greeter greet:@"Ada"].UTF8String);
    }
    return 0;
}
