const std = @import("std");

// Returns twice the supplied integer.
fn doubleValue(n: i32) i32 {
    return n * 2; // multiply input by 2
}

pub fn main() void {
    std.debug.print("{d} {d}\n", .{ doubleValue(6), doubleValue(-3) });
}
