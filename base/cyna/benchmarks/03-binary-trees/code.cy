struct TreeNode {
    left: ?^TreeNode;
    right: ?^TreeNode;
}

fn make_tree(depth: i64): ^TreeNode {
    if depth <= 0 {
        return new TreeNode{ left: none, right: none };
    }
    const left: ^TreeNode = make_tree(depth - 1);
    const right: ^TreeNode = make_tree(depth - 1);
    return new TreeNode{ left: left, right: right };
}

fn check_tree(node: &TreeNode): i64 {
    if node.left == none || node.right == none {
        return 1;
    }
    return 1 + check_tree(node.left!) + check_tree(node.right!);
}

fn check_depth(depth: i64, iterations: i64): i64 {
    var total: i64 = 0;
    var i: i64 = 0;
    while i < iterations {
        const tree: ^TreeNode = make_tree(depth);
        total = total + check_tree(tree);
        i = i + 1;
    }
    return total;
}
