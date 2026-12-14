const std = @import("std");

fn circleArea(radius: f64) f64 {
    return 3.141592653589793 * radius * radius;
}

fn divide(numerator: f64, denominator: f64) f64 {
    return numerator / denominator;
}

pub fn main() void {
    const area = circleArea(2.5);
    const infinity = divide(1.0, 0.0);
    const not_a_number = divide(0.0, 0.0);
    std.debug.print("area={d:.15} inf={any} nan={any}\n", .{
        area,
        std.math.isInf(infinity),
        std.math.isNan(not_a_number),
    });
}
