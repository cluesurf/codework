const std = @import("std");

const ConnectOptions = struct {
    host: []const u8,
    port: u16,
    tls: bool,
};

fn connect(buffer: []u8, options: ConnectOptions) ![]const u8 {
    const scheme = if (options.tls) "https" else "http";
    return std.fmt.bufPrint(buffer, "{s}://{s}:{d}", .{ scheme, options.host, options.port });
}

pub fn main() !void {
    var buffer: [64]u8 = undefined;
    const url = try connect(&buffer, .{ .tls = true, .port = 443, .host = "example.com" });
    std.debug.print("{s}\n", .{url});
}
