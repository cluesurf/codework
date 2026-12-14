// Cross-compile from one host with no external sysroot:
// zig build-exe -target x86_64-linux hello.zig
// zig build-exe -target aarch64-macos hello.zig
const std = @import("std");

pub fn main() void {
    std.debug.print("Hello, Ada!\n", .{});
}
