const std = @import("std");

fn applyTwice(func: *const fn (i32) i32, value: i32) i32 {
    return func(func(value));
}

fn addThree(x: i32) i32 {
    return x + 3;
}

pub fn main() void {
    const result = applyTwice(addThree, 4);
    std.debug.print("{d}\n", .{result});
}
