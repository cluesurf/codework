const std = @import("std");

pub fn main() void {
    const base: i32 = 10;
    const next = base + 5;
    var count: i32 = 0;
    count += 1;
    count += 1;
    std.debug.print("{d} {d} {d}\n", .{ base, next, count });
}
