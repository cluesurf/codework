// Build a fully static Linux executable with zero shared-library deps:
// zig build-exe -target x86_64-linux-musl -static -O ReleaseSafe hello.zig
// ldd ./hello
const std = @import("std");

pub fn main() void {
    std.debug.print("Hello, Ada!\n", .{});
}
