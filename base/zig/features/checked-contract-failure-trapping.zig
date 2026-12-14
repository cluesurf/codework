const std = @import("std");

fn readElement(items: []const i32, index: usize) i32 {
    // In Debug and ReleaseSafe modes, out-of-bounds access traps deterministically.
    return items[index];
}

pub fn main() void {
    const items = [_]i32{ 10, 20, 30 };
    std.debug.print("{d}\n", .{readElement(&items, 1)});
}
