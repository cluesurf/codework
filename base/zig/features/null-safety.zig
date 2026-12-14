const std = @import("std");

fn findCity(code: []const u8) ?[]const u8 {
    if (std.mem.eql(u8, code, "BKY")) {
        return "Berkeley";
    }
    return null;
}

fn cityOrUnknown(code: []const u8) []const u8 {
    return findCity(code) orelse "unknown";
}

pub fn main() void {
    std.debug.print("{s}\n{s}\n", .{ cityOrUnknown("BKY"), cityOrUnknown("ZZZ") });
}
