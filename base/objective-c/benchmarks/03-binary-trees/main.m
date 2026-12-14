#import <Foundation/Foundation.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>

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

int main(int argc, const char *argv[]) {
    @autoreleasepool {
        const int minDepth = 4;
        int requested = 14;
        if (argc > 1) {
            requested = (int)strtol(argv[1], NULL, 10);
        }

        int effectiveMax = requested < (minDepth + 2) ? (minDepth + 2) : requested;
        int stretchDepth = effectiveMax + 1;

        @autoreleasepool {
            TreeNode *stretchTree = [TreeNode newTreeWithDepth:stretchDepth];
            printf("stretch tree of depth %d\t check: %llu\n",
                   stretchDepth,
                   (unsigned long long)[stretchTree checkSum]);
        }

        TreeNode *longLivedTree = [TreeNode newTreeWithDepth:effectiveMax];

        for (int depth = minDepth; depth <= effectiveMax; depth += 2) {
            uint64_t iterations = 1ULL << (unsigned)(effectiveMax - depth + minDepth);
            uint64_t total = 0;
            for (uint64_t i = 0; i < iterations; i++) {
                @autoreleasepool {
                    TreeNode *tree = [TreeNode newTreeWithDepth:depth];
                    total += [tree checkSum];
                }
            }
            printf("%llu\t trees of depth %d\t check: %llu\n",
                   (unsigned long long)iterations,
                   depth,
                   (unsigned long long)total);
        }

        printf("long lived tree of depth %d\t check: %llu\n",
               effectiveMax,
               (unsigned long long)[longLivedTree checkSum]);
    }
    return 0;
}
