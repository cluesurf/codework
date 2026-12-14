const std = @import("std");

const Day = enum { Mon, Tue, Wed, Thu, Fri, Sat, Sun };

fn isWeekend(day: []const u8) bool {
    const parsed = std.meta.stringToEnum(Day, day) orelse return false;
    return switch (parsed) {
        .Sat, .Sun => true,
        else => false,
    };
}

pub fn main() void {
    std.debug.print("{any} {any} {any}\n", .{
        isWeekend("Sat"),
        isWeekend("Sun"),
        isWeekend("Mon"),
    });
}
