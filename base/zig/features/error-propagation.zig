const std = @import("std");

const PortError = error{ InvalidPort, PrivilegedPort };

fn parsePort(raw: []const u8) PortError!u16 {
    return std.fmt.parseInt(u16, raw, 10) catch return error.InvalidPort;
}

fn checkPrivileged(port: u16) PortError!u16 {
    if (port < 1024) return error.PrivilegedPort;
    return port;
}

fn openPort(raw: []const u8) PortError!u16 {
    return checkPrivileged(try parsePort(raw));
}

pub fn main() void {
    std.debug.print("{any} {any}\n", .{ openPort("8080"), openPort("80") });
}
