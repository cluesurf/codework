const std = @import("std");

const FloatPair = struct { f64, f64 };
const Point2D = FloatPair;

fn manhattan(point: Point2D) f64 {
    return @abs(point[0]) + @abs(point[1]);
}

pub fn main() void {
    const plain: FloatPair = .{ 3.0, 4.0 };
    std.debug.print("{d:.1} {d:.1}\n", .{ manhattan(plain), manhattan(.{ 3.0, 4.0 }) });
}
