#import <Foundation/Foundation.h>
#include <stdarg.h>

@interface MathHelper : NSObject
+ (NSInteger)sumAll:(NSNumber *)first, ... NS_REQUIRES_NIL_TERMINATION;
@end

@implementation MathHelper
+ (NSInteger)sumAll:(NSNumber *)first, ... {
    NSInteger total = 0;
    va_list arguments;
    va_start(arguments, first);
    for (NSNumber *current = first; current != nil; current = va_arg(arguments, NSNumber *)) {
        total += current.integerValue;
    }
    va_end(arguments);
    return total;
}
@end

int main(void) {
    @autoreleasepool {
        printf("%ld %ld\n",
               (long)[MathHelper sumAll:@1, @2, @3, @4, nil],
               (long)[MathHelper sumAll:nil]);
    }
    return 0;
}
