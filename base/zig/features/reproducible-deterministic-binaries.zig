// Emit bit-for-bit identical binaries across directories:
// zig build-exe -O ReleaseSafe -fstrip hello.zig
// sha256sum dir1/hello dir2/hello
const std = @import("std");

pub fn main() void {
    std.debug.print("Hello, Ada!\n", .{});
}
