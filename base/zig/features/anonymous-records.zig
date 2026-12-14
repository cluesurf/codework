const std = @import("std");

fn formatSummary(buffer: []u8, entry: anytype) ![]const u8 {
    return std.fmt.bufPrint(buffer, "{s}: {d}", .{ entry.name, entry.score });
}

pub fn main() !void {
    var buffer: [32]u8 = undefined;
    const summary = try formatSummary(&buffer, .{
        .name = "Ada",
        .score = @as(u32, 95),
    });
    std.debug.print("{s}\n", .{summary});
}
