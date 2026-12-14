const std = @import("std");

const TrafficLight = enum {
    red,
    yellow,
    green,
};

fn nextLight(light: TrafficLight) TrafficLight {
    return switch (light) {
        .red => .green,
        .green => .yellow,
        .yellow => .red,
    };
}

pub fn main() void {
    std.debug.print("{s} {s} {s}\n", .{
        @tagName(nextLight(.red)),
        @tagName(nextLight(.green)),
        @tagName(nextLight(.yellow)),
    });
}
