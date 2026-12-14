const std = @import("std");

fn addIntegers(left: i32, right: i32) callconv(.c) i32 {
    return left + right;
}

fn invokeCAbi(callback: *const fn (i32, i32) callconv(.c) i32) i32 {
    return callback(19, 23);
}

pub fn main() void {
    std.debug.print("{d}\n", .{invokeCAbi(&addIntegers)});
}
