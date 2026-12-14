// ZLS (Zig Language Server) provides hover signatures and go-to-definition for greet.
const std = @import("std");

pub fn greet(buffer: []u8, name: []const u8) ![]const u8 {
    return std.fmt.bufPrint(buffer, "Hello, {s}!", .{name});
}

pub fn main() !void {
    var buffer: [32]u8 = undefined;
    std.debug.print("{s}\n", .{try greet(&buffer, "Ada")});
}
