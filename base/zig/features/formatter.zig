// Format deterministically in place with: zig fmt formatter.zig
const std = @import("std");

fn greet(buffer: []u8, name: []const u8) ![]const u8 {
    return std.fmt.bufPrint(buffer, "Hello, {s}!", .{name});
}

pub fn main() !void {
    var buffer: [32]u8 = undefined;
    std.debug.print("{s}\n", .{try greet(&buffer, "Ada")});
}
