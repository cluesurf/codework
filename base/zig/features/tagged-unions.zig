const std = @import("std");

const Shape = union(enum) {
    circle: f64,
    rect: struct {
        width: f64,
        height: f64,
    },
};

fn area(shape: Shape) f64 {
    return switch (shape) {
        .circle => |radius| std.math.pi * radius * radius,
        .rect => |rect| rect.width * rect.height,
    };
}

pub fn main() void {
    const circle: Shape = .{ .circle = 2.0 };
    const rect: Shape = .{ .rect = .{ .width = 3.0, .height = 4.0 } };
    std.debug.print("{d:.5} {d:.1}\n", .{ area(circle), area(rect) });
}
