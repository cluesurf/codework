const std = @import("std");

/// Doubles an integer value.
/// - `n`: The input integer to multiply.
/// Returns `n * 2`.
pub fn double(n: i32) i32 {
    return n * 2;
}

pub fn main() void {
    std.debug.print("{d}\n", .{double(6)});
}
