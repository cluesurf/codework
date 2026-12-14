const std = @import("std");

fn resolvePort(raw: []const u8) !u16 {
    const port: u16 = cfg: {
        if (raw.len == 0) break :cfg 8080;
        break :cfg try std.fmt.parseInt(u16, raw, 10);
    };
    return port;
}

pub fn main() !void {
    std.debug.print("{d} {d}\n", .{ try resolvePort(""), try resolvePort("9000") });
}
