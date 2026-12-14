const std = @import("std");

const FloatBits = extern union {
    f: f32,
    bits: u32,
};

pub fn main() void {
    const value = FloatBits{ .f = 1.0 };
    std.debug.print("0x{X} size={d}\n", .{ value.bits, @sizeOf(FloatBits) });
}
