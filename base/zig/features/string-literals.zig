const std = @import("std");

pub fn main() void {
    const greeting: []const u8 = "Hello, \"world\"\n";
    std.debug.print("{s}length={d}\n", .{ greeting, greeting.len });
}
