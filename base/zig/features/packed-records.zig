const std = @import("std");

const Header = extern struct {
    tag: u8,
    id: u32,
};

const PackedHeader = extern struct {
    tag: u8 align(1),
    id: u32 align(1),
};

pub fn main() void {
    std.debug.print("Header={d} PackedHeader={d}\n", .{
        @sizeOf(Header),
        @sizeOf(PackedHeader),
    });
}
