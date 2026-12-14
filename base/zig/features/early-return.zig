const std = @import("std");

fn firstEven(numbers: []const i32) i32 {
    for (numbers) |value| {
        if (@rem(value, 2) == 0) return value;
    }
    return -1;
}

pub fn main() void {
    const with_even = [_]i32{ 1, 3, 8, 10 };
    const all_odd = [_]i32{ 1, 3, 5 };
    std.debug.print("{d} {d}\n", .{ firstEven(&with_even), firstEven(&all_odd) });
}
