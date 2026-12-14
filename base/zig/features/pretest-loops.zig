const std = @import("std");

fn halvings(start: u32) u32 {
    var current = start;
    var steps: u32 = 0;
    while (current > 1) : (steps += 1) {
        current /= 2;
    }
    return steps;
}

pub fn main() void {
    std.debug.print("{d} {d}\n", .{ halvings(16), halvings(1) });
}
