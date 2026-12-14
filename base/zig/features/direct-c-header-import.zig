// Compile with libc linked: zig build-exe -lc direct-c-header-import.zig
const std = @import("std");
const c = @cImport({
    @cInclude("math.h");
});

pub fn main() void {
    std.debug.print("{d:.1}\n", .{c.sqrt(81.0)});
}
