const std = @import("std");

pub fn main() void {
    const port: u16 = 8080;
    const next_port = port + 1;
    // port = 9090; // compile error: cannot assign to constant
    std.debug.print("port={d} next={d}\n", .{ port, next_port });
}
