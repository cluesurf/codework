const std = @import("std");

const ParsePortError = error{ InvalidPort, OutOfRange };

fn parsePort(text: []const u8) ParsePortError!u16 {
    const value = std.fmt.parseInt(u32, text, 10) catch return error.InvalidPort;
    if (value == 0 or value > 65535) return error.OutOfRange;
    return @intCast(value);
}

pub fn main() void {
    std.debug.print("{any} {any}\n", .{ parsePort("8080"), parsePort("0") });
}
