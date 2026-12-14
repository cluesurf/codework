const std = @import("std");

pub fn main() void {
    const color: @Vector(4, f32) = .{ 1.0, 0.5, 0.25, 1.0 };
    const swapped = @shuffle(f32, color, color, @Vector(3, i32){ 2, 1, 0 });
    const xy: @Vector(2, f32) = .{ 0.0, 1.0 };
    const updated = @shuffle(f32, color, xy, @Vector(4, i32){ -1, -2, 2, 3 });
    std.debug.print("swapped=({d:.2}, {d:.2}, {d:.2})\n", .{
        swapped[0],
        swapped[1],
        swapped[2],
    });
    std.debug.print("updated=({d:.2}, {d:.2}, {d:.2}, {d:.2})\n", .{
        updated[0],
        updated[1],
        updated[2],
        updated[3],
    });
}
