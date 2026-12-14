const std = @import("std");

const Verified = struct {};

const Token = struct {
    id: u32,
    marker: Verified,
};

fn verifyToken(token: Token) u32 {
    return token.id;
}

pub fn main() void {
    const token = Token{ .id = 7, .marker = .{} };
    std.debug.print("size={d} id={d}\n", .{ @sizeOf(Verified), verifyToken(token) });
}
