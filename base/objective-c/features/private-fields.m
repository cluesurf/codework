#import <Foundation/Foundation.h>

@interface SecretCounter : NSObject {
@private
    NSInteger _count;
}
- (NSInteger)next;
@end

@implementation SecretCounter
- (NSInteger)next {
    _count += 1;
    return _count;
}
@end

int main(void) {
    @autoreleasepool {
        SecretCounter *counter = [[SecretCounter alloc] init];
        // counter->_count; // Compile-time error: instance variable '_count' is private
        printf("%ld %ld\n", (long)[counter next], (long)[counter next]);
    }
    return 0;
}
