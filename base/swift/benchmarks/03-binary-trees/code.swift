final class TreeNode {
    let left: TreeNode?
    let right: TreeNode?

    init(_ left: TreeNode? = nil, _ right: TreeNode? = nil) {
        self.left = left
        self.right = right
    }
}

func makeTree(_ depth: Int) -> TreeNode {
    if depth == 0 {
        return TreeNode()
    }
    return TreeNode(makeTree(depth - 1), makeTree(depth - 1))
}

func checkTree(_ node: TreeNode) -> Int {
    if let left = node.left, let right = node.right {
        return 1 + checkTree(left) + checkTree(right)
    }
    return 1
}

func checkDepth(depth: Int, iterations: Int) -> Int {
    var total = 0
    for _ in 0..<iterations {
        let tree = makeTree(depth)
        total += checkTree(tree)
    }
    return total
}
