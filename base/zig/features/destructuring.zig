const std = @import("std");

const Point = struct { i32, i32 };

pub fn main() void {
    const point: Point = .{ 3, 4 };
    const pair: struct { []const u8, u32 } = .{ "Ada", 42 };
    const x, const y = point;
    const name, const score = pair;
    std.debug.print("x={d} y={d} name={s} score={d}\n", .{ x, y, name, score });
}
