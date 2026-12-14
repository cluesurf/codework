const std = @import("std");

pub fn main() void {
    const left: @Vector(4, f32) = .{ 1, 2, 3, 4 };
    const right: @Vector(4, f32) = .{ 5, 6, 7, 8 };
    const sum = left + right;
    std.debug.print("[{d:.0}, {d:.0}, {d:.0}, {d:.0}]\n", .{
        sum[0],
        sum[1],
        sum[2],
        sum[3],
    });
}
