const std = @import("std");
const code = @import("code.zig");

pub fn main(init: std.process.Init) !void {
    const allocator = init.gpa;
    const io = init.io;
    const args = try init.minimal.args.toSlice(init.arena.allocator());

    const requested: u32 = if (args.len > 1)
        try std.fmt.parseInt(u32, args[1], 10)
    else
        14;

    const min_depth: u32 = 4;
    const max_depth: u32 = @max(min_depth + 2, requested);
    const stretch_depth: u32 = max_depth + 1;

    var stdout_buf: [8192]u8 = undefined;
    var stdout_writer = std.Io.File.stdout().writerStreaming(io, &stdout_buf);
    const stdout = &stdout_writer.interface;

    const stretch_tree = try code.makeTree(allocator, stretch_depth);
    const stretch_check = code.checkTree(stretch_tree);
    code.destroyTree(allocator, stretch_tree);
    try stdout.print("stretch tree of depth {d}\t check: {d}\n", .{ stretch_depth, stretch_check });

    const long_lived_tree = try code.makeTree(allocator, max_depth);
    defer code.destroyTree(allocator, long_lived_tree);

    var depth: u32 = min_depth;
    while (depth <= max_depth) : (depth += 2) {
        const shift: u6 = @intCast(max_depth - depth + min_depth);
        const iterations: u64 = @as(u64, 1) << shift;
        const total = try code.checkDepth(allocator, depth, iterations);
        try stdout.print("{d}\t trees of depth {d}\t check: {d}\n", .{ iterations, depth, total });
    }

    try stdout.print("long lived tree of depth {d}\t check: {d}\n", .{ max_depth, code.checkTree(long_lived_tree) });
    try stdout.flush();
}
