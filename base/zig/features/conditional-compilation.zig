const std = @import("std");
const builtin = @import("builtin");

fn platformSep() []const u8 {
    if (builtin.os.tag == .windows) {
        return "\\";
    } else {
        return "/";
    }
}

pub fn main() void {
    std.debug.print("{s}\n", .{platformSep()});
}
