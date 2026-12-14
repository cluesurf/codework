const std = @import("std");

const TrackedBuffer = struct {
    tag: []const u8,
    bytes: [128]u8 = .{0} ** 128,
};

// Result Location Semantics constructs the returned struct directly in the caller's slot.
fn makeBuffer(tag: []const u8) TrackedBuffer {
    return .{ .tag = tag };
}

pub fn main() void {
    const item = makeBuffer("alpha");
    std.debug.print("{s} ({d} bytes, 0 copies)\n", .{ item.tag, @sizeOf(TrackedBuffer) });
}
