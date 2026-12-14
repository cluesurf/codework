class TreeNode(
    val left: TreeNode? = null,
    val right: TreeNode? = null,
)

fun makeTree(depth: Int): TreeNode {
    if (depth == 0) return TreeNode()
    return TreeNode(makeTree(depth - 1), makeTree(depth - 1))
}

fun checkTree(node: TreeNode): Int {
    val l = node.left
    val r = node.right
    return if (l != null && r != null) 1 + checkTree(l) + checkTree(r) else 1
}

fun runTrees(requestedDepth: Int): String {
    val minDepth = 4
    val maxDepth = maxOf(minDepth + 2, requestedDepth)
    val stretchDepth = maxDepth + 1
    val sb = StringBuilder()

    run {
        val stretchTree = makeTree(stretchDepth)
        sb.append("stretch tree of depth $stretchDepth\t check: ${checkTree(stretchTree)}\n")
    }

    val longLivedTree = makeTree(maxDepth)

    var depth = minDepth
    while (depth <= maxDepth) {
        val iterations = 1 shl (maxDepth - depth + minDepth)
        var total = 0
        for (i in 0 until iterations) {
            total += checkTree(makeTree(depth))
        }
        sb.append("$iterations\t trees of depth $depth\t check: $total\n")
        depth += 2
    }

    sb.append("long lived tree of depth $maxDepth\t check: ${checkTree(longLivedTree)}")
    return sb.toString()
}
