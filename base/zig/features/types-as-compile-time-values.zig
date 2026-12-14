const std = @import("std");

fn PairOf(comptime T: type) type {
    return struct { first: T, second: T };
}

pub fn main() void {
    const numbers = PairOf(i32){ .first = 4, .second = 9 };
    const flags = PairOf(bool){ .first = true, .second = false };
    std.debug.print("{d} {any}\n", .{ numbers.first + numbers.second, flags.first });
}
