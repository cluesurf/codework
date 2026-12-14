const std = @import("std");

fn blockScopeDemo() struct { i32, i32 } {
    const inner_total: i32 = blk: {
        const total: i32 = 25;
        break :blk total;
    };
    // The inner binding ended with its block, so `total` is fresh here.
    const total: i32 = 10;
    return .{ inner_total, total };
}

pub fn main() void {
    const inner_total, const outer_total = blockScopeDemo();
    std.debug.print("({d}, {d})\n", .{ inner_total, outer_total });
}
