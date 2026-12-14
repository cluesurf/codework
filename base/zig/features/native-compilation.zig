// Compile directly to a standalone native binary: zig build-exe -O ReleaseSafe hello.zig
const std = @import("std");

pub fn main() void {
    std.debug.print("Hello, Ada!\n", .{});
}
