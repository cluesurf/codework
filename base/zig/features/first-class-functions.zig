const std = @import("std");

const Operation = *const fn (i32) i32;

fn addOne(value: i32) i32 {
    return value + 1;
}

fn square(value: i32) i32 {
    return value * value;
}

fn applyAll(operations: []const Operation, initial: i32) i32 {
    var current = initial;
    for (operations) |operation| {
        current = operation(current);
    }
    return current;
}

pub fn main() void {
    const pipeline = [_]Operation{ &addOne, &square };
    std.debug.print("{d}\n", .{applyAll(&pipeline, 3)});
}
