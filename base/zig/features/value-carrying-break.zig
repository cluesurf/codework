const std = @import("std");

fn firstDoubledOverTen(nums: []const i32) ?i32 {
    return for (nums) |value| {
        if (value > 10) break value * 2;
    } else null;
}

pub fn main() void {
    const first = [_]i32{ 3, 7, 12, 19 };
    const second = [_]i32{ 1, 2, 11 };
    std.debug.print("{?d} {?d}\n", .{ firstDoubledOverTen(&first), firstDoubledOverTen(&second) });
}
