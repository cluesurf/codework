const std = @import("std");

fn sumPositive(items: []const i32) i32 {
    var total: i32 = 0;
    for (items) |value| {
        if (value < 0) continue;
        total += value;
    }
    return total;
}

pub fn main() void {
    const mixed = [_]i32{ 3, -1, 4, -2, 5 };
    const negative = [_]i32{ -5, -1 };
    std.debug.print("{d} {d}\n", .{ sumPositive(&mixed), sumPositive(&negative) });
}
