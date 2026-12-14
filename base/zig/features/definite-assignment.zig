const std = @import("std");

fn classifyScore(score: i32) []const u8 {
    const status: []const u8 = blk: {
        if (score >= 50) {
            break :blk "high";
        } else {
            break :blk "low";
        }
        // Omitting the else branch is rejected at compile time (type mismatch with void).
    };
    return status;
}

pub fn main() void {
    std.debug.print("{s} {s}\n", .{ classifyScore(72), classifyScore(30) });
}
