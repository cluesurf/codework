import std.conv : to;
import std.stdio : writefln;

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

void main(string[] args) {
    const int minDepth = 4;
    int requested = 14;
    if (args.length > 1) {
        requested = to!int(args[1]);
    }

    int effectiveMax = requested < (minDepth + 2) ? (minDepth + 2) : requested;
    int stretchDepth = effectiveMax + 1;

    Node stretch = makeTree(stretchDepth);
    writefln("stretch tree of depth %d\t check: %d", stretchDepth, checkTree(stretch));

    Node longLived = makeTree(effectiveMax);

    for (int depth = minDepth; depth <= effectiveMax; depth += 2) {
        ulong iterations = 1UL << cast(uint)(effectiveMax - depth + minDepth);
        ulong total = 0;
        for (ulong i = 0; i < iterations; i++) {
            Node tree = makeTree(depth);
            total += checkTree(tree);
        }
        writefln("%d\t trees of depth %d\t check: %d", iterations, depth, total);
    }

    writefln("long lived tree of depth %d\t check: %d", effectiveMax, checkTree(longLived));
}
