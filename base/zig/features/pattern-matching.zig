const std = @import("std");

fn classifyScore(score: u32) []const u8 {
    return switch (score) {
        100 => "perfect",
        80...99 => "strong",
        60...79 => "passing",
        else => "retry",
    };
}

pub fn main() void {
    const scores = [_]u32{ 100, 88, 65, 42 };
    for (scores) |score| {
        std.debug.print("{d} -> {s}\n", .{ score, classifyScore(score) });
    }
}
