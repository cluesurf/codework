const std = @import("std");

pub fn main() void {
    const left_shift = @as(i32, 3) << 2;
    const arithmetic_right = @as(i32, -16) >> 2;
    const bits: u32 = @bitCast(@as(i32, -16));
    const logical_right = bits >> 2;
    std.debug.print("{d} {d} {d}\n", .{ left_shift, arithmetic_right, logical_right });
}
