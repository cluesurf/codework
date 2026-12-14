const std = @import("std");

fn stringifyValue(comptime T: type, value: T) usize {
    if (T == []const u8) {
        return value.len;
    } else {
        return @intCast(value + 1);
    }
}

pub fn main() void {
    std.debug.print("{d} {d}\n", .{
        stringifyValue([]const u8, "hello"),
        stringifyValue(i32, 10),
    });
}
