object Main {
  private final class TreeNode(val left: TreeNode, val right: TreeNode) {
    def check(): Int = {
      if (left == null) 1
      else 1 + left.check() + right.check()
    }
  }

  private def makeTree(depth: Int): TreeNode = {
    if (depth <= 0) new TreeNode(null, null)
    else new TreeNode(makeTree(depth - 1), makeTree(depth - 1))
  }

  def main(args: Array[String]): Unit = {
    val minDepth = 4
    val requestedDepth = if (args.nonEmpty) args(0).toInt else 14
    val maxDepth = math.max(minDepth + 2, requestedDepth)
    val stretchDepth = maxDepth + 1

    val sb = new java.lang.StringBuilder()
    sb.append("stretch tree of depth ").append(stretchDepth)
      .append("\t check: ").append(makeTree(stretchDepth).check()).append('\n')

    val longLivedTree = makeTree(maxDepth)

    var depth = minDepth
    while (depth <= maxDepth) {
      val iterations = 1 << (maxDepth - depth + minDepth)
      var check = 0
      var i = 0
      while (i < iterations) {
        check += makeTree(depth).check()
        i += 1
      }
      sb.append(iterations).append("\t trees of depth ").append(depth)
        .append("\t check: ").append(check).append('\n')
      depth += 2
    }

    sb.append("long lived tree of depth ").append(maxDepth)
      .append("\t check: ").append(longLivedTree.check())

    println(sb.toString)
  }
}
