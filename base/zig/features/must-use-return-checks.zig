const std = @import("std");

fn saveRecord(id: u32) !bool {
    if (id == 0) return error.InvalidId;
    return true;
}

pub fn main() !void {
    // A bare call `saveRecord(1);` is a compile error: error union is ignored.
    const status = try saveRecord(1);
    std.debug.print("saved={any}\n", .{status});
}
