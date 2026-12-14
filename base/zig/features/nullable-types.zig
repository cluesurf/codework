const std = @import("std");

fn findNick(id: u32) ?[]const u8 {
    if (id == 1) return "ada";
    return null;
}

fn nickLength(id: u32) usize {
    return if (findNick(id)) |nick| nick.len else 0;
}

pub fn main() void {
    std.debug.print("{d} {d}\n", .{ nickLength(1), nickLength(9) });
}
