const std = @import("std");

pub fn main() void {
    comptime {
        std.debug.assert(@sizeOf(*const u64) == 8);
        std.debug.assert(@sizeOf(?*const u64) == 8);
    }
    std.debug.print("ptr={d} opt_ptr={d}\n", .{ @sizeOf(*const u64), @sizeOf(?*const u64) });
}
