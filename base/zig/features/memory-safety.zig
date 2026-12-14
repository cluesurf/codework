const std = @import("std");

fn sumSlice(values: []const i32) i32 {
    var total: i32 = 0;
    for (values) |value| total += value;
    return total;
}

pub fn main() !void {
    var list = std.ArrayList(i32).init(std.heap.page_allocator);
    defer list.deinit();
    try list.appendSlice(&[_]i32{ 2, 4, 6 });
    const total = sumSlice(list.items);
    try list.append(8);
    std.debug.print("sum={d} len={d}\n", .{ total, list.items.len });
}
