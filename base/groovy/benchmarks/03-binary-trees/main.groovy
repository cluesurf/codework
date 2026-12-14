import groovy.transform.CompileStatic

@CompileStatic
class TreeNode {
    TreeNode left
    TreeNode right

    TreeNode(TreeNode left, TreeNode right) {
        this.left = left
        this.right = right
    }
}

@CompileStatic
TreeNode makeTree(int depth) {
    if (depth <= 0) {
        return new TreeNode(null, null)
    }
    return new TreeNode(makeTree(depth - 1), makeTree(depth - 1))
}

@CompileStatic
long checkTree(TreeNode node) {
    if (node.left == null || node.right == null) {
        return 1L
    }
    return 1L + checkTree(node.left) + checkTree(node.right)
}

@CompileStatic
void runTrees(int requested) {
    int minDepth = 4
    int effectiveMax = Math.max(minDepth + 2, requested)
    int stretchDepth = effectiveMax + 1

    long stretchCheck = checkTree(makeTree(stretchDepth))
    println "stretch tree of depth ${stretchDepth}\t check: ${stretchCheck}"

    TreeNode longLived = makeTree(effectiveMax)

    for (int depth = minDepth; depth <= effectiveMax; depth += 2) {
        int iterations = 1 << (effectiveMax - depth + minDepth)
        long total = 0L
        for (int i = 0; i < iterations; i++) {
            total += checkTree(makeTree(depth))
        }
        println "${iterations}\t trees of depth ${depth}\t check: ${total}"
    }

    long longCheck = checkTree(longLived)
    println "long lived tree of depth ${effectiveMax}\t check: ${longCheck}"
}

int requested = args.length > 0 ? Integer.parseInt(args[0]) : 14
runTrees(requested)
