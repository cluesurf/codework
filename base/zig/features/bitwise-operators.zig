const std = @import("std");

pub fn main() void {
    const mask_a: u8 = 0b1100;
    const mask_b: u8 = 0b1010;
    const bit_and = mask_a & mask_b;
    const bit_or = mask_a | mask_b;
    const bit_xor = mask_a ^ mask_b;
    const bit_not = (~mask_a) & 0b1111;
    std.debug.print("and={d} or={d} xor={d} not={d}\n", .{
        bit_and,
        bit_or,
        bit_xor,
        bit_not,
    });
}
