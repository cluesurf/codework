#import <Foundation/Foundation.h>

@interface CacheNode : NSObject
@property (nonatomic, copy, readonly) NSString *label;
- (instancetype)initWithLabel:(NSString *)label;
@end

@implementation CacheNode
- (instancetype)initWithLabel:(NSString *)label {
    if ((self = [super init])) { _label = [label copy]; }
    return self;
}
@end

int main(void) {
    @autoreleasepool {
        CacheNode *strongNode = [[CacheNode alloc] initWithLabel:@"cache"];
        __weak CacheNode *weakNode = strongNode;
        @autoreleasepool {
            CacheNode *upgraded = weakNode;
            printf("alive=%s\n", upgraded.label.UTF8String);
        }
        strongNode = nil;
        printf("after=%s\n", weakNode == nil ? "nil" : "alive");
    }
    return 0;
}
