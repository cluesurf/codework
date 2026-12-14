const std = @import("std");

fn requireUpper(buffer: []u8, text: ?[]const u8) []u8 {
    const present = text.?;
    return std.ascii.upperString(buffer, present);
}

pub fn main() void {
    var buffer: [16]u8 = undefined;
    const upper = requireUpper(&buffer, "ada");
    // _ = requireUpper(&buffer, null); // runtime panic: attempt to use null value
    std.debug.print("{s}\n", .{upper});
}
