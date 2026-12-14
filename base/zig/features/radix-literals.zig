const std = @import("std");

pub fn main() void {
    const binary: u32 = 0b101010;
    const octal: u32 = 0o52;
    const hexadecimal: u32 = 0x2A;
    const all_equal = (binary == octal) and (octal == hexadecimal);
    std.debug.print("{d} {d} {d} {any}\n", .{ binary, octal, hexadecimal, all_equal });
}
