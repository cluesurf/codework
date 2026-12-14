const std = @import("std");

const TrafficLight = enum {
    red,
    yellow,
    green,
};

fn nextLight(light: TrafficLight) TrafficLight {
    // Omitting any enum variant without `else` is a compile-time error.
    return switch (light) {
        .red => .green,
        .green => .yellow,
        .yellow => .red,
    };
}

pub fn main() void {
    const first = nextLight(.red);
    const second = nextLight(first);
    const third = nextLight(second);
    std.debug.print("{s} -> {s} -> {s}\n", .{
        @tagName(first),
        @tagName(second),
        @tagName(third),
    });
}
