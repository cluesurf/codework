// Recompile only invalidated declarations on edit: zig build --watch -fincremental
const std = @import("std");

fn moduleA() i32 {
    return 20;
}

fn moduleB() i32 {
    return 22;
}

pub fn main() void {
    std.debug.print("{d}\n", .{moduleA() + moduleB()});
}
