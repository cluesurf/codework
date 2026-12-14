const std = @import("std");

fn displayName(nickname: ?[]const u8) []const u8 {
    return nickname orelse "guest";
}

pub fn main() void {
    const nickname: ?[]const u8 = null;
    std.debug.print("{s} {s}\n", .{ displayName(nickname), displayName("Ada") });
}
