const std = @import("std");

fn grade(score: u8) []const u8 {
    return switch (score) {
        90...100 => "A",
        80...89 => "B",
        0...79 => "C",
        else => "invalid",
    };
}

pub fn main() void {
    std.debug.print("{s} {s} {s}\n", .{ grade(95), grade(80), grade(65) });
}
