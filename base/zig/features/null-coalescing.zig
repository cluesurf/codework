const std = @import("std");

fn resolveTimeout(configured: ?u32) u32 {
    return configured orelse 30;
}

pub fn main() void {
    std.debug.print("{d} {d} {d}\n", .{
        resolveTimeout(null),
        resolveTimeout(0),
        resolveTimeout(10),
    });
}
