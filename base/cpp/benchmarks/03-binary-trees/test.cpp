#include "code.cpp"
#include <cstdint>
#include <cstdlib>
#include <iostream>

int main(int argc, char** argv) {
    int requested = argc > 1 ? std::atoi(argv[1]) : 14;
    const int minDepth = 4;
    int maxDepth = requested < minDepth + 2 ? minDepth + 2 : requested;
    int stretchDepth = maxDepth + 1;

    std::cout << "stretch tree of depth " << stretchDepth
              << "\t check: " << checkTree(makeTree(stretchDepth).get()) << '\n';

    auto longLivedTree = makeTree(maxDepth);

    for (int depth = minDepth; depth <= maxDepth; depth += 2) {
        int64_t iterations = int64_t{1} << (maxDepth - depth + minDepth);
        int64_t total = 0;
        for (int64_t i = 0; i < iterations; ++i) {
            total += checkTree(makeTree(depth).get());
        }
        std::cout << iterations << "\t trees of depth " << depth
                  << "\t check: " << total << '\n';
    }

    std::cout << "long lived tree of depth " << maxDepth
              << "\t check: " << checkTree(longLivedTree.get()) << '\n';
    return 0;
}
