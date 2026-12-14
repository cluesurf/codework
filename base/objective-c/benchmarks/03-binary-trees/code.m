#import <Foundation/Foundation.h>
#include <stdint.h>

@interface TreeNode : NSObject
@property (nonatomic, strong) TreeNode *left;
@property (nonatomic, strong) TreeNode *right;
@end

@implementation TreeNode

+ (instancetype)newTreeWithDepth:(int)depth {
    TreeNode *node = [[TreeNode alloc] init];
    if (depth > 0) {
        node.left = [TreeNode newTreeWithDepth:depth - 1];
        node.right = [TreeNode newTreeWithDepth:depth - 1];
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
        @autoreleasepool {
            TreeNode *tree = [TreeNode newTreeWithDepth:depth];
            total += [tree checkSum];
        }
    }
    return total;
}
