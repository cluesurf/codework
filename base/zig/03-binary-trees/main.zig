const std = @import("std");

const TreeNode = struct {
    left: ?*TreeNode,
    right: ?*TreeNode,
};

fn makeTree(allocator: std.mem.Allocator, depth: u32) !*TreeNode {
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

fn checkTree(node: *const TreeNode) u64 {
    const left = node.left orelse return 1;
    const right = node.right orelse return 1;
    return 1 + checkTree(left) + checkTree(right);
}

fn destroyTree(allocator: std.mem.Allocator, node: *TreeNode) void {
    if (node.left) |left| destroyTree(allocator, left);
    if (node.right) |right| destroyTree(allocator, right);
    allocator.destroy(node);
}

pub fn main() !void {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    const args = try std.process.argsAlloc(allocator);
    defer std.process.argsFree(allocator, args);

    const requested: u32 = if (args.len > 1)
        try std.fmt.parseInt(u32, args[1], 10)
    else
        14;

    const min_depth: u32 = 4;
    const max_depth: u32 = @max(min_depth + 2, requested);
    const stretch_depth: u32 = max_depth + 1;

    var buffered = std.io.bufferedWriter(std.io.getStdOut().writer());
    const stdout = buffered.writer();

    const stretch_tree = try makeTree(allocator, stretch_depth);
    const stretch_check = checkTree(stretch_tree);
    destroyTree(allocator, stretch_tree);
    try stdout.print("stretch tree of depth {d}\t check: {d}\n", .{ stretch_depth, stretch_check });

    const long_lived_tree = try makeTree(allocator, max_depth);
    defer destroyTree(allocator, long_lived_tree);

    var depth: u32 = min_depth;
    while (depth <= max_depth) : (depth += 2) {
        const shift: u6 = @intCast(max_depth - depth + min_depth);
        const iterations: u64 = @as(u64, 1) << shift;
        var total: u64 = 0;
        var i: u64 = 0;
        while (i < iterations) : (i += 1) {
            const tree = try makeTree(allocator, depth);
            total += checkTree(tree);
            destroyTree(allocator, tree);
        }
        try stdout.print("{d}\t trees of depth {d}\t check: {d}\n", .{ iterations, depth, total });
    }

    try stdout.print("long lived tree of depth {d}\t check: {d}\n", .{ max_depth, checkTree(long_lived_tree) });
    try buffered.flush();
}
