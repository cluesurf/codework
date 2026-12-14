const std = @import("std");

fn middle(comptime T: type, triple: struct { T, T, T }) T {
    _, const center, _ = triple;
    return center;
}

pub fn main() void {
    const number = middle(i32, .{ 1, 42, 9 });
    const text = middle([]const u8, .{ "a", "b", "c" });
    std.debug.print("{d} {s}\n", .{ number, text });
}
