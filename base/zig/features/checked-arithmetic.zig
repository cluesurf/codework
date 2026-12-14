const std = @import("std");

fn checkedAdd(left: u8, right: u8) error{Overflow}!u8 {
    const sum, const overflow = @addWithOverflow(left, right);
    if (overflow != 0) return error.Overflow;
    return sum;
}

pub fn main() void {
    std.debug.print("{any} {any}\n", .{
        checkedAdd(200, 50),
        checkedAdd(250, 10),
    });
}
