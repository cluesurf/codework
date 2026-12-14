const std = @import("std");

const UartControl = packed struct(u32) {
    enable: u1 = 0,
    baud_divider: u7 = 0,
    reserved: u24 = 0,
};

fn configureUart(register: *volatile UartControl) void {
    register.* = .{ .enable = 1, .baud_divider = 12 };
}

pub fn main() void {
    // On bare metal: const uart: *volatile UartControl = @ptrFromInt(0x4000_1000);
    var simulated: UartControl = .{};
    configureUart(&simulated);
    const raw: u32 = @bitCast(simulated);
    std.debug.print("0x{X}\n", .{raw});
}
