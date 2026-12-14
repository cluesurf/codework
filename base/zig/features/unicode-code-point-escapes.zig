const std = @import("std");

pub fn main() void {
    const badge = "\u{03BB} \u{1F680}";
    var iterator = std.unicode.Utf8View.initUnchecked(badge).iterator();
    var scalars: [3]u21 = undefined;
    var index: usize = 0;
    while (iterator.nextCodepoint()) |code_point| : (index += 1) {
        scalars[index] = code_point;
    }
    std.debug.print("{s} -> [0x{X}, 0x{X}, 0x{X}]\n", .{
        badge,
        scalars[0],
        scalars[1],
        scalars[2],
    });
}
