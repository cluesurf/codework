const std = @import("std");

fn joinTwo(
    buffer: []u8,
    first: []const u8,
    second: []const u8,
) ![]const u8 {
    return std.fmt.bufPrint(buffer, "{s}-{s}", .{ first, second });
}

pub fn main() !void {
    const colors = [_][]const u8{
        "red",
        "green",
        "blue",
    };
    var buffer: [32]u8 = undefined;
    const joined = try joinTwo(&buffer, "red", "blue",);
    std.debug.print("{d} {s}\n", .{ colors.len, joined });
}
