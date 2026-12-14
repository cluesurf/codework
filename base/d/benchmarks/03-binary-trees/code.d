module code;

import std.format : format;

final class Node {
    Node left;
    Node right;

    this(Node left, Node right) {
        this.left = left;
        this.right = right;
    }
}

Node makeTree(int depth) {
    if (depth == 0) {
        return new Node(null, null);
    }
    return new Node(makeTree(depth - 1), makeTree(depth - 1));
}

ulong checkTree(const Node node) {
    if (node.left is null) {
        return 1;
    }
    return 1 + checkTree(node.left) + checkTree(node.right);
}

string[] runBinaryTrees(int requested) {
    const int minDepth = 4;
    int effectiveMax = requested < (minDepth + 2) ? (minDepth + 2) : requested;
    int stretchDepth = effectiveMax + 1;

    string[] lines;
    Node stretch = makeTree(stretchDepth);
    lines ~= format("stretch tree of depth %d\t check: %d", stretchDepth, checkTree(stretch));

    Node longLived = makeTree(effectiveMax);

    for (int depth = minDepth; depth <= effectiveMax; depth += 2) {
        ulong iterations = 1UL << cast(uint)(effectiveMax - depth + minDepth);
        ulong total = 0;
        for (ulong i = 0; i < iterations; i++) {
            Node tree = makeTree(depth);
            total += checkTree(tree);
        }
        lines ~= format("%d\t trees of depth %d\t check: %d", iterations, depth, total);
    }

    lines ~= format("long lived tree of depth %d\t check: %d", effectiveMax, checkTree(longLived));
    return lines;
}
