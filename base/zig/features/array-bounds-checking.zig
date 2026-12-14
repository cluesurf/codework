const std = @import("std");

fn readAt(numbers: []const i32, index: usize) i32 {
    return numbers[index];
}

pub fn main() void {
    const numbers = [_]i32{ 10, 20, 30 };
    std.debug.print("{d}\n", .{readAt(&numbers, 2)});
    // _ = readAt(&numbers, 5); // runtime panic: index out of bounds
}
