const std = @import("std");

fn pulseRegister(status_register: *volatile u32) struct { u32, u32 } {
    status_register.* = 0x1;
    status_register.* = 0x2;
    const first = status_register.*;
    const second = status_register.*;
    return .{ first, second };
}

pub fn main() void {
    var simulated: u32 = 0;
    const first, const second = pulseRegister(&simulated);
    std.debug.print("0x{X} 0x{X}\n", .{ first, second });
}
