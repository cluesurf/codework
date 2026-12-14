public type TreeNode record {|
    TreeNode? left;
    TreeNode? right;
|};

public function makeTree(int depth) returns TreeNode {
    if depth <= 0 {
        return {left: (), right: ()};
    }
    return {
        left: makeTree(depth - 1),
        right: makeTree(depth - 1)
    };
}

public function checkTree(TreeNode node) returns int {
    TreeNode? leftChild = node.left;
    TreeNode? rightChild = node.right;
    if leftChild is TreeNode && rightChild is TreeNode {
        return 1 + checkTree(leftChild) + checkTree(rightChild);
    }
    return 1;
}

public function runBinaryTrees(int requestedMaxDepth) returns string[] {
    int minimumDepth = 4;
    int effectiveMax = requestedMaxDepth < minimumDepth + 2 ? minimumDepth + 2 : requestedMaxDepth;
    int stretchDepth = effectiveMax + 1;
    string[] lines = [];

    int stretchCheck = checkTree(makeTree(stretchDepth));
    lines.push(string `stretch tree of depth ${stretchDepth}${"\t"} check: ${stretchCheck}`);

    TreeNode longLivedTree = makeTree(effectiveMax);

    int depth = minimumDepth;
    while depth <= effectiveMax {
        int iterations = 1 << (effectiveMax - depth + minimumDepth);
        int total = 0;
        int iteration = 0;
        while iteration < iterations {
            total += checkTree(makeTree(depth));
            iteration += 1;
        }
        lines.push(string `${iterations}${"\t"} trees of depth ${depth}${"\t"} check: ${total}`);
        depth += 2;
    }

    int longLivedCheck = checkTree(longLivedTree);
    lines.push(string `long lived tree of depth ${effectiveMax}${"\t"} check: ${longLivedCheck}`);
    return lines;
}
