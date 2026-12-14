const std = @import("std");

const PacketHeader = extern struct {
    tag: u8,
    flags: u8,
    length: u16,
};

pub fn main() void {
    std.debug.print("size={d} offsets=({d}, {d}, {d})\n", .{
        @sizeOf(PacketHeader),
        @offsetOf(PacketHeader, "tag"),
        @offsetOf(PacketHeader, "flags"),
        @offsetOf(PacketHeader, "length"),
    });
}
