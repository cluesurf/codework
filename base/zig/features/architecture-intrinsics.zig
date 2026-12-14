const std = @import("std");

fn addFourF32(left: @Vector(4, f32), right: @Vector(4, f32)) @Vector(4, f32) {
    // Lowers directly to target SIMD add (NEON fadd.4s / SSE addps).
    return left + right;
}

pub fn main() void {
    const sum = addFourF32(.{ 1, 2, 3, 4 }, .{ 10, 20, 30, 40 });
    std.debug.print("{d:.1} {d:.1} {d:.1} {d:.1}\n", .{ sum[0], sum[1], sum[2], sum[3] });
}
