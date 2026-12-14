const std = @import("std");
const code = @import("code.zig");

pub fn main(init: std.process.Init) !void {
    try std.Io.File.stdout().writeStreamingAll(init.io, code.greeting());
}
