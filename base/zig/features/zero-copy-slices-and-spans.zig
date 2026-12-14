const std = @import("std");

pub fn main() void {
    const data = [_]i32{ 10, 20, 30, 40, 50 };
    const middle: []const i32 = data[1..4];
    var sum: i32 = 0;
    for (middle) |value| sum += value;
    const same_addr = @intFromPtr(&middle[0]) == @intFromPtr(&data[1]);
    std.debug.print("sum={d} zero_copy={any}\n", .{ sum, same_addr });
}
