#import "code.m"
#include <stdio.h>
#include <stdlib.h>

int main(int argc, const char *argv[]) {
    OBJC_POOL_BEGIN
        const int minDepth = 4;
        int requested = 14;
        if (argc > 1) {
            requested = (int)strtol(argv[1], NULL, 10);
        }

        int effectiveMax = requested < (minDepth + 2) ? (minDepth + 2) : requested;
        int stretchDepth = effectiveMax + 1;

        OBJC_POOL_BEGIN
            TreeNode *stretchTree = [TreeNode createTreeWithDepth:stretchDepth];
            printf("stretch tree of depth %d\t check: %llu\n",
                   stretchDepth,
                   (unsigned long long)[stretchTree checkSum]);
            OBJC_RELEASE(stretchTree);
        OBJC_POOL_END

        TreeNode *longLivedTree = [TreeNode createTreeWithDepth:effectiveMax];

        for (int depth = minDepth; depth <= effectiveMax; depth += 2) {
            uint64_t iterations = 1ULL << (unsigned)(effectiveMax - depth + minDepth);
            uint64_t total = checkDepth(depth, iterations);
            printf("%llu\t trees of depth %d\t check: %llu\n",
                   (unsigned long long)iterations,
                   depth,
                   (unsigned long long)total);
        }

        printf("long lived tree of depth %d\t check: %llu\n",
               effectiveMax,
               (unsigned long long)[longLivedTree checkSum]);
        OBJC_RELEASE(longLivedTree);
    OBJC_POOL_END
    return 0;
}
