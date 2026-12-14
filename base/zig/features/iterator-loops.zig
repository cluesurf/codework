const std = @import("std");

fn totalChars(words: []const []const u8) usize {
    var total: usize = 0;
    for (words) |word| {
        total += word.len;
    }
    return total;
}

pub fn main() void {
    const words = [_][]const u8{ "ant", "bear", "cat" };
    const empty = [_][]const u8{};
    std.debug.print("{d} {d}\n", .{ totalChars(&words), totalChars(&empty) });
}
