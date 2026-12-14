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

let args = CommandLine.arguments
let requestedDepth = args.count > 1 ? (Int(args[1]) ?? 14) : 14
let minDepth = 4
let maxDepth = max(minDepth + 2, requestedDepth)
let stretchDepth = maxDepth + 1

do {
    let stretchTree = makeTree(stretchDepth)
    print("stretch tree of depth \(stretchDepth)\t check: \(checkTree(stretchTree))")
}

let longLivedTree = makeTree(maxDepth)

var depth = minDepth
while depth <= maxDepth {
    let iterations = 1 << (maxDepth - depth + minDepth)
    var total = 0
    for _ in 0..<iterations {
        let tree = makeTree(depth)
        total += checkTree(tree)
    }
    print("\(iterations)\t trees of depth \(depth)\t check: \(total)")
    depth += 2
}

print("long lived tree of depth \(maxDepth)\t check: \(checkTree(longLivedTree))")
