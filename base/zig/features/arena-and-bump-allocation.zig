const std = @import("std");

const Node = struct { id: u64, value: u64 };

pub fn main() !void {
    var backing: [256]u8 = undefined;
    var arena = std.heap.FixedBufferAllocator.init(&backing);
    const allocator = arena.allocator();
    for (0..3) |index| {
        const node = try allocator.create(Node);
        node.* = .{ .id = index, .value = index * 10 };
    }
    const used_before = arena.end_index;
    arena.reset();
    std.debug.print("before={d} after={d}\n", .{ used_before, arena.end_index });
}
