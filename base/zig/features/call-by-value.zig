const std = @import("std");

fn addTenLocally(amount: i32) i32 {
    var local_amount = amount;
    local_amount = local_amount + 10;
    return local_amount;
}

pub fn main() void {
    const price: i32 = 50;
    const updated = addTenLocally(price);
    std.debug.print("returned={d} price={d}\n", .{ updated, price });
}
