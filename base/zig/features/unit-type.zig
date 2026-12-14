const std = @import("std");

fn recordPing() void {
    return {};
}

fn verifyUnit() bool {
    const done: void = recordPing();
    return std.meta.eql(done, {});
}

pub fn main() void {
    std.debug.print("equal={any} size={d}\n", .{ verifyUnit(), @sizeOf(void) });
}
