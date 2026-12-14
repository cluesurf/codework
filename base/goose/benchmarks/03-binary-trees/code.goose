// Authored from upstream Goose documentation awaiting maintainer execution verification.
// Complete binary trees stored inline in a grow-only data-stack arena.

struct TreeNode {
    left: i32,
    right: i32,
}

fn build_node(nodes: TreeNode[>..], depth: i32) -> i32 {
    if depth <= 0 {
        let idx = nodes.len as! i32;
        nodes.push(TreeNode { -1, -1 });
        return idx;
    }
    let left_idx = build_node(nodes, depth - 1);
    let right_idx = build_node(nodes, depth - 1);
    let idx = nodes.len as! i32;
    nodes.push(TreeNode { left_idx, right_idx });
    return idx;
}

fn check_node(nodes: TreeNode[:], idx: i32) -> i64 {
    let node = nodes[idx];
    if node.left < 0 {
        return 1;
    }
    return 1 + check_node(nodes, node.left) + check_node(nodes, node.right);
}

fn build_and_check(depth: i32) -> i64 {
    var nodes: TreeNode[>..] = [];
    let top = build_node(nodes, depth);
    return check_node(nodes, top);
}
