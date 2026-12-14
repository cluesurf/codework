const std = @import("std");

pub fn main() void {
    const one_million: u32 = 1_000_000;
    const equal = one_million == 1000000;
    std.debug.print("{d} {any}\n", .{ one_million, equal });
}
