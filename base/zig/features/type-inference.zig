const std = @import("std");

pub fn main() void {
    const items = [_]i32{ 1, 2, 3 };
    var total: i32 = 0;
    for (items) |value| {
        const doubled = value * 2;
        total += doubled;
    }
    std.debug.print("{d}\n", .{total});
}
