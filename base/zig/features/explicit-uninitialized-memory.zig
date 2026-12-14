const std = @import("std");

pub fn main() void {
    var scratch: [4]u8 = undefined;
    for (&scratch, 1..) |*slot, value| {
        slot.* = @intCast(value);
    }
    var sum: u32 = 0;
    for (scratch) |byte| sum += byte;
    std.debug.print("{d}\n", .{sum});
}
