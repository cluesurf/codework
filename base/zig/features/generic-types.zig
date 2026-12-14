const std = @import("std");

fn firstOrDefault(comptime T: type, items: []const T, fallback: T) T {
    if (items.len == 0) return fallback;
    return items[0];
}

pub fn main() void {
    const numbers = [_]i32{ 10, 20 };
    const empty = [_][]const u8{};
    const first_number = firstOrDefault(i32, &numbers, 0);
    const first_label = firstOrDefault([]const u8, &empty, "none");
    std.debug.print("{d} {s}\n", .{ first_number, first_label });
}
