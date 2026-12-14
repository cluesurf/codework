const std = @import("std");

fn logHere(buffer: []u8) ![]const u8 {
    const location = @src();
    return std.fmt.bufPrint(buffer, "{s}:{d}", .{ location.file, location.line });
}

pub fn main() !void {
    var buffer: [128]u8 = undefined;
    std.debug.print("{s}\n", .{try logHere(&buffer)});
}
