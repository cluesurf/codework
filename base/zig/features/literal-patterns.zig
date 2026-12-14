const std = @import("std");

fn httpLabel(code: u16) []const u8 {
    return switch (code) {
        200 => "ok",
        404 => "not_found",
        500 => "server_error",
        else => "other",
    };
}

pub fn main() void {
    std.debug.print("{s} {s} {s}\n", .{
        httpLabel(200),
        httpLabel(404),
        httpLabel(418),
    });
}
