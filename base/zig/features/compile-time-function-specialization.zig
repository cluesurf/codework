const std = @import("std");

fn powerFixed(base: i64, comptime exponent: usize) i64 {
    var result: i64 = 1;
    inline for (0..exponent) |_| {
        result *= base;
    }
    return result;
}

pub fn main() void {
    std.debug.print("{d} {d}\n", .{ powerFixed(4, 3), powerFixed(2, 5) });
}
