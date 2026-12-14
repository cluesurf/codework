const std = @import("std");

pub fn main() void {
    const added = @as(u8, 250) +% @as(u8, 10);
    const subtracted = @as(u8, 2) -% @as(u8, 5);
    std.debug.print("wrap_add={d} wrap_sub={d}\n", .{ added, subtracted });
}
