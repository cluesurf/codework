const std = @import("std");

fn lineTotal(unit_price: i32, quantity: i32) i32 {
    return unit_price * quantity;
}

pub fn main() void {
    const total: i32 = lineTotal(15, 3);
    std.debug.print("{d}\n", .{total});
}
