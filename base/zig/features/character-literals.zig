const std = @import("std");

pub fn main() void {
    const letter: u21 = 'A';
    const omega: u21 = 'Ω';
    std.debug.print("{u}={d} {u}={d}\n", .{ letter, letter, omega, omega });
}
