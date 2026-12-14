const std = @import("std");

const Auth = struct {
    pub const Token = opaque {};

    pub fn issueToken(raw: *const []const u8) *const Token {
        return @ptrCast(raw);
    }

    pub fn tokenPrefix(token: *const Token) []const u8 {
        const raw: *const []const u8 = @ptrCast(@alignCast(token));
        const slice = raw.*;
        return slice[0..@min(slice.len, 3)];
    }
};

pub fn main() void {
    const raw: []const u8 = "abc123";
    const token: *const Auth.Token = Auth.issueToken(&raw);
    // _ = Auth.tokenPrefix("abc123"); // compile error: expected *const Auth.Token
    std.debug.print("{s}\n", .{Auth.tokenPrefix(token)});
}
