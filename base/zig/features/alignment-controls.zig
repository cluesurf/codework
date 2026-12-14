const std = @import("std");

const CacheLineCounter = struct {
    count: u64 align(64) = 0,
};

pub fn main() void {
    var counter = CacheLineCounter{ .count = 1 };
    const aligned = @intFromPtr(&counter) % 64 == 0;
    std.debug.print("align={d} mod64_zero={any}\n", .{ @alignOf(CacheLineCounter), aligned });
}
