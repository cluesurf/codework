// Embeds adjacent version.txt ("1.4.0") directly into the binary at compile time.
const std = @import("std");

const embedded_version = @embedFile("version.txt");

pub fn main() void {
    const trimmed = std.mem.trim(u8, embedded_version, " \r\n");
    std.debug.print("{s} ({d} bytes)\n", .{ trimmed, trimmed.len });
}
