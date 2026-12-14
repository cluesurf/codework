const std = @import("std");

pub fn main() void {
    const value: u32 = 0x000000F5;
    const pop = @popCount(value);
    const leading = @clz(value);
    const rotated = std.math.rotl(u32, value, 4);
    std.debug.print("pop={d} clz={d} rotl=0x{X:0>8}\n", .{ pop, leading, rotated });
}
