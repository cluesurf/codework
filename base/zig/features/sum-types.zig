const std = @import("std");

const Shape = union(enum) {
    circle: f64,
    rectangle: struct { width: f64, height: f64 },
};

fn area(shape: Shape) f64 {
    return switch (shape) {
        .circle => |radius| std.math.pi * radius * radius,
        .rectangle => |rect| rect.width * rect.height,
    };
}

pub fn main() void {
    std.debug.print("{d:.5}\n", .{area(.{ .circle = 2.0 })});
    std.debug.print("{d:.1}\n", .{area(.{ .rectangle = .{ .width = 3.0, .height = 4.0 } })});
}
