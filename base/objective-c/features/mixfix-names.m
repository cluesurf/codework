#import <Foundation/Foundation.h>

@interface Conditional : NSObject
+ (NSInteger)if:(BOOL)condition then:(NSInteger)whenTrue else:(NSInteger)whenFalse;
@end

@implementation Conditional
+ (NSInteger)if:(BOOL)condition then:(NSInteger)whenTrue else:(NSInteger)whenFalse {
    return condition ? whenTrue : whenFalse;
}
@end

int main(void) {
    @autoreleasepool {
        NSInteger first = [Conditional if:YES then:10 else:20];
        NSInteger second = [Conditional if:NO then:10 else:20];
        printf("%ld %ld\n", (long)first, (long)second);
    }
    return 0;
}
