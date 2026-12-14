const std = @import("std");

fn readEscaped() []const u8 {
    const @"type": []const u8 = "widget";
    return @"type";
}

pub fn main() void {
    std.debug.print("{s}\n", .{readEscaped()});
}
