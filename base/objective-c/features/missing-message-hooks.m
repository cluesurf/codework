#import <Foundation/Foundation.h>

@protocol DynamicMessages
- (NSString *)fetchUser:(NSNumber *)identifier;
- (NSString *)ping;
@end

@interface DynamicProxy : NSObject
@end

@implementation DynamicProxy
- (NSMethodSignature *)methodSignatureForSelector:(SEL)selector {
    NSString *name = NSStringFromSelector(selector);
    NSUInteger argCount = [name componentsSeparatedByString:@":"].count - 1;
    NSMutableString *types = [NSMutableString stringWithString:@"@@:"];
    for (NSUInteger index = 0; index < argCount; index++) {
        [types appendString:@"@"];
    }
    return [NSMethodSignature signatureWithObjCTypes:types.UTF8String];
}
- (void)forwardInvocation:(NSInvocation *)invocation {
    NSString *selectorName = [NSStringFromSelector(invocation.selector)
        stringByTrimmingCharactersInSet:[NSCharacterSet characterSetWithCharactersInString:@":"]];
    NSMutableArray<NSString *> *parts = [NSMutableArray array];
    for (NSUInteger index = 2; index < invocation.methodSignature.numberOfArguments; index++) {
        __unsafe_unretained id argument = nil;
        [invocation getArgument:&argument atIndex:(NSInteger)index];
        [parts addObject:[argument description]];
    }
    __autoreleasing NSString *reply = [NSString stringWithFormat:@"called:%@(%@)",
        selectorName, [parts componentsJoinedByString:@", "]];
    [invocation setReturnValue:&reply];
}
@end

int main(void) {
    @autoreleasepool {
        id proxy = [DynamicProxy new];
        printf("%s | %s\n",
               [(id<DynamicMessages>)proxy fetchUser:@42].UTF8String,
               [(id<DynamicMessages>)proxy ping].UTF8String);
    }
    return 0;
}
