#include "code.c"
#include <inttypes.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>

int main(int argc, char **argv) {
    const int min_depth = 4;
    int requested = 14;
    if (argc > 1) {
        requested = (int)strtol(argv[1], NULL, 10);
    }

    int effective_max = requested < (min_depth + 2) ? (min_depth + 2) : requested;
    int stretch_depth = effective_max + 1;

    Node *stretch = make_tree(stretch_depth);
    printf("stretch tree of depth %d\t check: %" PRIu64 "\n", stretch_depth, check_tree(stretch));
    free_tree(stretch);

    Node *long_lived = make_tree(effective_max);

    for (int depth = min_depth; depth <= effective_max; depth += 2) {
        uint64_t iterations = 1ULL << (unsigned)(effective_max - depth + min_depth);
        uint64_t total = 0;
        for (uint64_t i = 0; i < iterations; i++) {
            Node *tree = make_tree(depth);
            total += check_tree(tree);
            free_tree(tree);
        }
        printf("%" PRIu64 "\t trees of depth %d\t check: %" PRIu64 "\n", iterations, depth, total);
    }

    printf("long lived tree of depth %d\t check: %" PRIu64 "\n", effective_max, check_tree(long_lived));
    free_tree(long_lived);
    return 0;
}
