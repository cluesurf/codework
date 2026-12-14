const std = @import("std");

pub fn main() void {
    const exact_half_plus: f64 = 0x1.8p-1;
    const sixteen: f64 = 0x1.0p4;
    std.debug.print("{d:.2} {any} {d:.1}\n", .{
        exact_half_plus,
        exact_half_plus == 0.75,
        sixteen,
    });
}
