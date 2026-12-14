const std = @import("std");

fn positiveRatio(numerator: i32, denominator: i32) i32 {
    std.debug.assert(denominator > 0);
    return @divTrunc(numerator, denominator);
}

pub fn main() void {
    std.debug.print("{d}\n", .{positiveRatio(10, 2)});
    // _ = positiveRatio(10, 0); // panics with assertion failure in Debug/ReleaseSafe
}
