const std = @import("std");

fn parityLabel(value: i32) []const u8 {
    return switch (@mod(value, 2)) {
        0 => "even",
        1 => "odd",
        else => unreachable,
    };
}

pub fn main() void {
    std.debug.print("{s} {s}\n", .{ parityLabel(4), parityLabel(7) });
}
