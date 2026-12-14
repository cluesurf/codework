const std = @import("std");

pub const TreeNode = struct {
    left: ?*TreeNode,
    right: ?*TreeNode,
};

pub fn makeTree(allocator: std.mem.Allocator, depth: u32) !*TreeNode {
    const node = try allocator.create(TreeNode);
    if (depth == 0) {
        node.* = .{ .left = null, .right = null };
        return node;
    }
    errdefer allocator.destroy(node);
    const left = try makeTree(allocator, depth - 1);
    errdefer destroyTree(allocator, left);
    const right = try makeTree(allocator, depth - 1);
    node.* = .{ .left = left, .right = right };
    return node;
}

pub fn checkTree(node: *const TreeNode) u64 {
    const left = node.left orelse return 1;
    const right = node.right orelse return 1;
    return 1 + checkTree(left) + checkTree(right);
}

pub fn destroyTree(allocator: std.mem.Allocator, node: *TreeNode) void {
    if (node.left) |left| destroyTree(allocator, left);
    if (node.right) |right| destroyTree(allocator, right);
    allocator.destroy(node);
}

pub fn checkDepth(allocator: std.mem.Allocator, depth: u32, iterations: u64) !u64 {
    var total: u64 = 0;
    var i: u64 = 0;
    while (i < iterations) : (i += 1) {
        const tree = try makeTree(allocator, depth);
        total += checkTree(tree);
        destroyTree(allocator, tree);
    }
    return total;
}
