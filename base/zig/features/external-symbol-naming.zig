const std = @import("std");

fn computeTotal(a: i32, b: i32) callconv(.c) i32 {
    return a + b;
}

comptime {
    @export(&computeTotal, .{ .name = "math_sum_v1", .linkage = .strong });
}

pub fn main() void {
    std.debug.print("{d}\n", .{computeTotal(11, 9)});
}
