// build.zig.zon:
// .{ .name = .hello_demo, .version = "0.1.0", .paths = .{""} }
//
// Build and run: zig build run
const std = @import("std");

pub fn main() void {
    std.debug.print("hello-demo\n", .{});
}
