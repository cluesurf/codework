// Compile with libm linked: zig build-exe -lc -lm zero-overhead-ffi.zig
const std = @import("std");

extern "c" fn hypot(x: f64, y: f64) f64;

pub fn main() void {
    std.debug.print("{d:.1} {d:.1}\n", .{ hypot(3.0, 4.0), hypot(5.0, 12.0) });
}
