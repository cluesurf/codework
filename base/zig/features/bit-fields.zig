const std = @import("std");

const PacketFlags = packed struct(u8) {
    version: u3,
    priority: u2,
    active: u1,
    padding: u2 = 0,
};

pub fn main() void {
    const flags = PacketFlags{ .version = 5, .priority = 3, .active = 1 };
    std.debug.print("({d}, {d}, {d}) size={d}\n", .{
        flags.version,
        flags.priority,
        flags.active,
        @sizeOf(PacketFlags),
    });
}
