// Compile with libc linked: zig build-exe -lc foreign-function-declarations.zig
const std = @import("std");

extern "c" fn abs(value: c_int) c_int;

pub fn main() void {
    std.debug.print("{d} {d}\n", .{ abs(-42), abs(17) });
}
