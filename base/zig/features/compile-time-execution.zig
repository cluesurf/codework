const std = @import("std");

fn factorial(n: u64) u64 {
    var product: u64 = 1;
    for (2..n + 1) |factor| product *= factor;
    return product;
}

const FACT_6 = comptime factorial(6);

pub fn main() void {
    std.debug.print("{d}\n", .{FACT_6});
}
