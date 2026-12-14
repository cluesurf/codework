const std = @import("std");

pub fn main() void {
    const pair: struct { []const u8, u32 } = .{ "Ada", 1843 };
    std.debug.print("first={s} second={d}\n", .{ pair[0], pair[1] });
}
