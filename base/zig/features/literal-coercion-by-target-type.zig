const std = @import("std");

fn takeInt32(x: i32) i32 {
    return x;
}

fn takeFloat64(y: f64) f64 {
    return y;
}

pub fn main() void {
    const limit = 10;
    std.debug.print("{d} {d:.1}\n", .{ takeInt32(limit), takeFloat64(limit) });
}
