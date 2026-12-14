const std = @import("std");

fn parsePort(text: []const u8) !u16 {
    return std.fmt.parseInt(u16, text, 10) catch return error.InvalidPort;
}

fn sumPorts(first: []const u8, second: []const u8) !u16 {
    return (try parsePort(first)) + (try parsePort(second));
}

pub fn main() void {
    std.debug.print("{any} {any}\n", .{ sumPorts("8000", "80"), sumPorts("bad", "80") });
}
