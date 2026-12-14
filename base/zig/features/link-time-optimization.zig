// Cross-unit inlining with LTO:
// zig build-exe -flto -O ReleaseFast main_unit.zig math_unit.zig
const std = @import("std");

export fn doubleVal(value: i32) i32 {
    return value * 2;
}

pub fn main() void {
    std.debug.print("{d}\n", .{doubleVal(21)});
}
