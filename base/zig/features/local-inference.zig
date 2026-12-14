const std = @import("std");

fn summarize() usize {
    const count = 42;
    const scores = [_]f64{ 1.5, 2.5 };
    return count + scores.len;
}

pub fn main() void {
    std.debug.print("{d}\n", .{summarize()});
}
