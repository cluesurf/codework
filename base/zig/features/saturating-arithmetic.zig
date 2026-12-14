const std = @import("std");

pub fn main() void {
    const added = @as(u8, 250) +| @as(u8, 20);
    const subtracted = @as(u8, 5) -| @as(u8, 12);
    std.debug.print("sat_add={d} sat_sub={d}\n", .{ added, subtracted });
}
