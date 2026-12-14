const std = @import("std");

const Adder = struct {
    const base: i32 = 10;

    pub fn addBase(x: i32) i32 {
        return x + base;
    }
};

fn caller() struct { i32, i32 } {
    const base: i32 = 100;
    return .{ Adder.addBase(5), base };
}

pub fn main() void {
    const sum, const caller_base = caller();
    std.debug.print("sum={d} caller_base={d}\n", .{ sum, caller_base });
}
