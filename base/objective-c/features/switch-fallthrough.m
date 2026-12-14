#import <Foundation/Foundation.h>

typedef NS_ENUM(NSInteger, Role) { RoleAdmin, RoleEditor, RoleViewer };

static NSArray<NSString *> *permissions(Role role) {
    NSMutableArray<NSString *> *result = [NSMutableArray array];
    switch (role) {
        case RoleAdmin:
            [result addObject:@"delete"];
            __attribute__((fallthrough));
        case RoleEditor:
            [result addObject:@"write"];
            __attribute__((fallthrough));
        case RoleViewer:
            [result addObject:@"read"];
            break;
    }
    return result;
}

int main(void) {
    @autoreleasepool {
        printf("%s | %s\n",
               [permissions(RoleAdmin) componentsJoinedByString:@","].UTF8String,
               [permissions(RoleViewer) componentsJoinedByString:@","].UTF8String);
    }
    return 0;
}
