const std = @import("std");

pub fn main() void {
    const values = [_]i32{ 10, 20, 30, 40 };
    const pointer: [*]const i32 = &values;
    const third = (pointer + 2)[0];
    const end = pointer + 3;
    const distance = (@intFromPtr(end) - @intFromPtr(pointer)) / @sizeOf(i32);
    std.debug.print("value={d} distance={d}\n", .{ third, distance });
}
