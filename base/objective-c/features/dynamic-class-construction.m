#import <Foundation/Foundation.h>
#import <objc/runtime.h>

static const void *NameKey = &NameKey;

@protocol DynamicGreeterProtocol
- (NSString *)greet;
@end

static NSString *dynamicGreet(id self, SEL _cmd) {
    (void)_cmd;
    NSString *name = objc_getAssociatedObject(self, NameKey);
    return [NSString stringWithFormat:@"hi from %@", name];
}

int main(void) {
    @autoreleasepool {
        Class greeterClass = objc_allocateClassPair([NSObject class], "DynamicGreeter", 0);
        class_addMethod(greeterClass, @selector(greet), (IMP)dynamicGreet, "@@:");
        objc_registerClassPair(greeterClass);
        id instance = [[greeterClass alloc] init];
        objc_setAssociatedObject(instance, NameKey, @"Ada", OBJC_ASSOCIATION_COPY_NONATOMIC);
        NSString *message = [(id<DynamicGreeterProtocol>)instance greet];
        printf("%s | %s\n", message.UTF8String, NSStringFromClass(greeterClass).UTF8String);
    }
    return 0;
}
