const std = @import("std");

fn secondValue(comptime First: type, comptime Second: type, pair: struct { First, Second }) Second {
    var kept: Second = undefined;
    _, kept = pair;
    return kept;
}

pub fn main() void {
    const number = secondValue(i32, i32, .{ 10, 42 });
    const text = secondValue([]const u8, []const u8, .{ "skip", "keep" });
    std.debug.print("{d} {s}\n", .{ number, text });
}
