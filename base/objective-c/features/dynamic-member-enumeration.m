#import <Foundation/Foundation.h>
#import <objc/runtime.h>

@interface UserRecord : NSObject
@property (nonatomic, assign) NSInteger id;
@property (nonatomic, copy) NSString *name;
@property (nonatomic, assign) BOOL active;
@end
@implementation UserRecord
@end

static NSArray<NSString *> *sortedKeys(id object) {
    unsigned int count = 0;
    objc_property_t *properties = class_copyPropertyList([object class], &count);
    NSMutableArray<NSString *> *names = [NSMutableArray arrayWithCapacity:count];
    for (unsigned int index = 0; index < count; index++) {
        NSString *name = @(property_getName(properties[index])) ?: @"";
        [names addObject:name];
    }
    free(properties);
    return [names sortedArrayUsingSelector:@selector(compare:)];
}

int main(void) {
    @autoreleasepool {
        UserRecord *user = [UserRecord new];
        user.id = 7;
        user.name = @"Ada";
        user.active = YES;
        printf("[%s]\n", [sortedKeys(user) componentsJoinedByString:@", "].UTF8String);
    }
    return 0;
}
