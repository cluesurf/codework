#import <Foundation/Foundation.h>
#include <stdint.h>

#if defined(__has_feature) && __has_feature(objc_arc)
#define OBJC_ARC_ENABLED 1
#define OBJC_RELEASE(x) ((void)0)
#define OBJC_POOL_BEGIN @autoreleasepool {
#define OBJC_POOL_END }
#else
#define OBJC_ARC_ENABLED 0
#define OBJC_RELEASE(x) [(x) release]
#define OBJC_POOL_BEGIN { NSAutoreleasePool *_objc_pool = [[NSAutoreleasePool alloc] init];
#define OBJC_POOL_END [_objc_pool drain]; }
#endif

@interface TreeNode : NSObject {
    TreeNode *_left;
    TreeNode *_right;
}
@property (nonatomic, retain) TreeNode *left;
@property (nonatomic, retain) TreeNode *right;
@end

@implementation TreeNode
@synthesize left = _left;
@synthesize right = _right;

#if !OBJC_ARC_ENABLED
- (void)dealloc {
    [_left release];
    [_right release];
    [super dealloc];
}
#endif

+ (TreeNode *)createTreeWithDepth:(int)depth {
    TreeNode *node = [[TreeNode alloc] init];
    if (depth > 0) {
        TreeNode *l = [TreeNode createTreeWithDepth:depth - 1];
        TreeNode *r = [TreeNode createTreeWithDepth:depth - 1];
        node.left = l;
        node.right = r;
        OBJC_RELEASE(l);
        OBJC_RELEASE(r);
    }
    return node;
}

- (uint64_t)checkSum {
    if (self.left == nil) {
        return 1;
    }
    return 1 + [self.left checkSum] + [self.right checkSum];
}

@end

static uint64_t checkDepth(int depth, uint64_t iterations) {
    uint64_t total = 0;
    for (uint64_t i = 0; i < iterations; i++) {
        OBJC_POOL_BEGIN
            TreeNode *tree = [TreeNode createTreeWithDepth:depth];
            total += [tree checkSum];
            OBJC_RELEASE(tree);
        OBJC_POOL_END
    }
    return total;
}
