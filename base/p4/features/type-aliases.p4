#include <core.p4>

typedef tuple<bit<32>, bit<32>> Point2D;

bit<32> manhattan(in Point2D p) {
    return p[0] + p[1];
}

control TypeAliasesDemo(out bit<32> distance) {
    apply {
        // Point2D and tuple<bit<32>, bit<32>> are transparently interchangeable
        tuple<bit<32>, bit<32>> rawPoint = { 32w3, 32w4 };
        distance = manhattan(rawPoint); // 7
    }
}
