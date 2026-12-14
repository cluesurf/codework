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

fun main(args: Array<String>) {
    val requestedDepth = args.getOrNull(0)?.toIntOrNull() ?: 14
    val minDepth = 4
    val maxDepth = maxOf(minDepth + 2, requestedDepth)
    val stretchDepth = maxDepth + 1

    run {
        val stretchTree = makeTree(stretchDepth)
        println("stretch tree of depth $stretchDepth\t check: ${checkTree(stretchTree)}")
    }

    val longLivedTree = makeTree(maxDepth)

    var depth = minDepth
    while (depth <= maxDepth) {
        val iterations = 1 shl (maxDepth - depth + minDepth)
        var total = 0
        for (i in 0 until iterations) {
            total += checkTree(makeTree(depth))
        }
        println("$iterations\t trees of depth $depth\t check: $total")
        depth += 2
    }

    println("long lived tree of depth $maxDepth\t check: ${checkTree(longLivedTree)}")
}
