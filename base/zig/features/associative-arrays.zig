const std = @import("std");

pub fn main() !void {
    const allocator = std.heap.page_allocator;
    var scores: std.StringHashMapUnmanaged(u32) = .{};
    defer scores.deinit(allocator);

    try scores.put(allocator, "ada", 95);
    try scores.put(allocator, "lin", 88);
    try scores.put(allocator, "sam", 91);
    try scores.put(allocator, "lin", 92);

    std.debug.print("lin={d} ada={d}\n", .{
        scores.get("lin").?,
        scores.get("ada").?,
    });
}
