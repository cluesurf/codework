const std = @import("std");

fn runScore() i32 {
    var score: i32 = 10;
    score = score + 15;
    score = 40;
    return score;
}

pub fn main() void {
    std.debug.print("{d}\n", .{runScore()});
}
