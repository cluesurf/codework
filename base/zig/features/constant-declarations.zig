const std = @import("std");

const MAX_RETRIES: u32 = 3;

fn totalAttempts(extra: u32) u32 {
    return MAX_RETRIES + extra;
}

pub fn main() void {
    std.debug.print("{d}\n", .{totalAttempts(2)});
}
