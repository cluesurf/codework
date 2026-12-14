const std = @import("std");

const Particle = struct { x: f32, y: f32, mass: f32 };

pub fn main() !void {
    var particles: std.MultiArrayList(Particle) = .{};
    defer particles.deinit(std.heap.page_allocator);
    for ([_]f32{ 1, 2, 3, 4 }) |x| {
        try particles.append(std.heap.page_allocator, .{ .x = x, .y = 0, .mass = 1 });
    }
    for (particles.items(.x)) |*x| {
        x.* += 10;
    }
    std.debug.print("particle[2].x={d:.0}\n", .{particles.get(2).x});
}
