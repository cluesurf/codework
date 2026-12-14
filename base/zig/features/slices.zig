const std = @import("std");

fn sum(values: []const i32) i32 {
    var total: i32 = 0;
    for (values) |value| total += value;
    return total;
}

pub fn main() void {
    const items = [_]i32{ 10, 20, 30, 40, 50 };
    const middle: []const i32 = items[1..4];
    std.debug.print("{d}\n", .{sum(middle)});
}
