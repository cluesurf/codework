const std = @import("std");

fn computeArea(width: i32, height: i32) i32 {
    const extra = width + height;
    // Omitting the discard below triggers: error: unused local constant
    _ = extra;
    return width * height;
}

pub fn main() void {
    std.debug.print("{d}\n", .{computeArea(6, 7)});
}
