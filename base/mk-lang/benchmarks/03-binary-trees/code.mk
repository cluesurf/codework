export struct TreeNode {
    left: ?&TreeNode
    right: ?&TreeNode
}

export MakeTree(alloc: &Allocator, depth: i64): AllocError!&TreeNode {
    if depth <= 0 {
        return try alloc.New(TreeNode{ left: none, right: none })
    }
    let l = try MakeTree(alloc, depth - 1)
    let r = try MakeTree(alloc, depth - 1)
    return try alloc.New(TreeNode{ left: l, right: r })
}

export CheckTree(node: &TreeNode): i64 {
    if let l = node.left {
        if let r = node.right {
            return 1 + CheckTree(l) + CheckTree(r)
        }
    }
    return 1
}

export FreeTree(alloc: &Allocator, node: &TreeNode): void {
    if let l = node.left {
        FreeTree(alloc, l)
    }
    if let r = node.right {
        FreeTree(alloc, r)
    }
    alloc.Free(node)
}

export RunBinaryTrees(sys: &System, maxDepth: i64): Error!void {
    let minDepth: i64 = 4
    var effectiveMax = maxDepth
    if effectiveMax < minDepth + 2 {
        effectiveMax = minDepth + 2
    }
    let stretchDepth = effectiveMax + 1

    let stretch = try MakeTree(sys.alloc, stretchDepth)
    let stretchCheck = CheckTree(stretch)
    FreeTree(sys.alloc, stretch)
    try sys.Print("stretch tree of depth {d}\t check: {c}\n", (d: stretchDepth, c: stretchCheck))

    let longLived = try MakeTree(sys.alloc, effectiveMax)
    defer FreeTree(sys.alloc, longLived)

    var depth = minDepth
    while depth <= effectiveMax {
        let iterations: i64 = 1 << (effectiveMax - depth + minDepth)
        var total: i64 = 0
        var i: i64 = 0
        while i < iterations {
            let tree = try MakeTree(sys.alloc, depth)
            total += CheckTree(tree)
            FreeTree(sys.alloc, tree)
            i += 1
        }
        try sys.Print("{n}\t trees of depth {d}\t check: {c}\n", (n: iterations, d: depth, c: total))
        depth += 2
    }

    let longCheck = CheckTree(longLived)
    try sys.Print("long lived tree of depth {d}\t check: {c}\n", (d: effectiveMax, c: longCheck))
}
