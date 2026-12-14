const std = @import("std");

fn sumNonZero(items: []const i32) i32 {
    var total: i32 = 0;
    for (items, 0..) |item, index| {
        if (index + 8 < items.len) {
            @prefetch(&items[index + 8], .{ .rw = .read, .locality = 3, .cache = .data });
        }
        if (item != 0) {
            @branchHint(.likely);
            total += item;
        }
    }
    return total;
}

pub fn main() void {
    const items = [_]i32{ 3, 0, 5, 2, 0, 10 };
    std.debug.print("{d}\n", .{sumNonZero(&items)});
}
