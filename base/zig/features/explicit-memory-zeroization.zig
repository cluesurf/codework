const std = @import("std");

pub fn main() void {
    var key_buf = [_]u8{0xA5} ** 32;
    const tag = key_buf[0] ^ key_buf[31];
    std.crypto.secureZero(u8, &key_buf);
    var remaining: u8 = 0;
    for (key_buf) |byte| remaining |= byte;
    std.debug.print("tag={d} wiped={any}\n", .{ tag, remaining == 0 });
}
