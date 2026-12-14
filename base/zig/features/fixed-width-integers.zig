const std = @import("std");

pub fn main() void {
    const small: i8 = 127;
    const port: u16 = 65535;
    const counter: i64 = 1_000_000_000_000;
    std.debug.print("i8={d} ({d}B) u16={d} ({d}B) i64={d} ({d}B)\n", .{
        small,
        @sizeOf(i8),
        port,
        @sizeOf(u16),
        counter,
        @sizeOf(i64),
    });
}
