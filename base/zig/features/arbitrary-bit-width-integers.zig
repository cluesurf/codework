const std = @import("std");

pub fn main() void {
    const sum5 = @as(u5, 12) + @as(u5, 7);
    const sum12 = @as(i12, 1000) + @as(i12, 1000);
    const wrapped, const overflowed = @addWithOverflow(@as(u5, 31), @as(u5, 1));
    std.debug.print("u5={d} i12={d} overflow={d} wrapped={d}\n", .{
        sum5,
        sum12,
        overflowed,
        wrapped,
    });
}
