const std = @import("std");

pub fn main() void {
    var count: i32 = 10;
    const pointer: *i32 = &count;
    pointer.* = 25;
    std.debug.print("{d}\n", .{count});
}
