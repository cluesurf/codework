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
String runTrees(int requested) {
    int minDepth = 4
    int effectiveMax = Math.max(minDepth + 2, requested)
    int stretchDepth = effectiveMax + 1
    StringBuilder sb = new StringBuilder()

    long stretchCheck = checkTree(makeTree(stretchDepth))
    sb.append("stretch tree of depth ").append(stretchDepth)
      .append("\t check: ").append(stretchCheck).append('\n')

    TreeNode longLived = makeTree(effectiveMax)

    for (int depth = minDepth; depth <= effectiveMax; depth += 2) {
        int iterations = 1 << (effectiveMax - depth + minDepth)
        long total = 0L
        for (int i = 0; i < iterations; i++) {
            total += checkTree(makeTree(depth))
        }
        sb.append(iterations).append("\t trees of depth ").append(depth)
          .append("\t check: ").append(total).append('\n')
    }

    long longCheck = checkTree(longLived)
    sb.append("long lived tree of depth ").append(effectiveMax)
      .append("\t check: ").append(longCheck)
    return sb.toString()
}
