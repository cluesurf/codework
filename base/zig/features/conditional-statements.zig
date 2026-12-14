const std = @import("std");

fn recordSign(n: i32, log: *std.ArrayListUnmanaged([]const u8), allocator: std.mem.Allocator) !void {
    if (n > 0) {
        try log.append(allocator, "pos");
    } else if (n == 0) {
        try log.append(allocator, "zero");
    } else {
        try log.append(allocator, "neg");
    }
}

pub fn main() !void {
    const allocator = std.heap.page_allocator;
    var log: std.ArrayListUnmanaged([]const u8) = .{};
    defer log.deinit(allocator);
    try recordSign(4, &log, allocator);
    try recordSign(0, &log, allocator);
    try recordSign(-9, &log, allocator);
    for (log.items) |entry| std.debug.print("{s}\n", .{entry});
}
