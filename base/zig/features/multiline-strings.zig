const std = @import("std");

pub fn main() void {
    const address =
        \\Line 1
        \\Line 2
    ;
    var line_count: usize = 0;
    var lines = std.mem.splitScalar(u8, address, '\n');
    while (lines.next()) |_| line_count += 1;
    std.debug.print("{s}\nlines={d}\n", .{ address, line_count });
}
