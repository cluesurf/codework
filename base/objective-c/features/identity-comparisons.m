#import <Foundation/Foundation.h>

@interface Node : NSObject
@property (nonatomic, readonly) NSInteger value;
- (instancetype)initWithValue:(NSInteger)value;
@end

@implementation Node
- (instancetype)initWithValue:(NSInteger)value {
    if ((self = [super init])) { _value = value; }
    return self;
}
- (BOOL)isEqual:(id)other {
    return [other isKindOfClass:[Node class]] && ((Node *)other).value == self.value;
}
- (NSUInteger)hash { return (NSUInteger)self.value; }
@end

int main(void) {
    @autoreleasepool {
        Node *first = [[Node alloc] initWithValue:1];
        Node *second = [[Node alloc] initWithValue:1];
        Node *same = first;
        printf("sameId=%s diffId=%s equal=%s\n",
               first == same ? "YES" : "NO",
               first == second ? "YES" : "NO",
               [first isEqual:second] ? "YES" : "NO");
    }
    return 0;
}
