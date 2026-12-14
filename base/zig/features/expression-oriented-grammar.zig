const std = @import("std");

fn parity(value: i32) []const u8 {
    const label = if (@mod(value, 2) == 0) "even" else "odd";
    return label;
}

pub fn main() void {
    std.debug.print("{s} {s}\n", .{ parity(4), parity(7) });
}
