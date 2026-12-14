const std = @import("std");

const ServerOptions = struct {
    host: []const u8 = "localhost",
    port: u16 = 8080,
    tls: bool = false,
};

pub fn main() void {
    const options: ServerOptions = .{ .port = 9000 };
    std.debug.print("{s}:{d} tls={any}\n", .{ options.host, options.port, options.tls });
}
