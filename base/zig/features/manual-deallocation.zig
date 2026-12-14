const std = @import("std");

pub fn main() !void {
    const allocator = std.heap.page_allocator;
    var items: ?[]i32 = try allocator.alloc(i32, 4);
    items.?[0] = 5;
    items.?[1] = 10;
    items.?[2] = 15;
    items.?[3] = 20;
    var sum: i32 = 0;
    for (items.?) |value| sum += value;
    allocator.free(items.?);
    items = null;
    std.debug.print("sum={d} released={any}\n", .{ sum, items == null });
}
