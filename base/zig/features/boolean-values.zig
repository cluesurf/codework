const std = @import("std");

pub fn main() void {
    const is_ready: bool = true;
    const has_error: bool = false;
    const can_run = is_ready and !has_error;
    const blocked = !is_ready or has_error;
    const is_bool = @TypeOf(is_ready) == bool;
    // if (1) {} // compile error: expected type 'bool', found 'comptime_int'
    std.debug.print("{any} {any} {any}\n", .{ can_run, blocked, is_bool });
}
