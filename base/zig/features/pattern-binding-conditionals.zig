const std = @import("std");

fn formatPort(buffer: []u8, maybe_port: ?u16) ![]const u8 {
    if (maybe_port) |port| {
        return std.fmt.bufPrint(buffer, ":{d}", .{port});
    }
    return "default";
}

pub fn main() !void {
    var buffer: [16]u8 = undefined;
    const some = try formatPort(&buffer, 8080);
    const none = try formatPort(&buffer, null);
    std.debug.print("{s} {s}\n", .{ some, none });
}
