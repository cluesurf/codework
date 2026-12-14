const std = @import("std");

fn classify(temperature: i32) []const u8 {
    const tier: []const u8 = if (temperature >= 30)
        "hot"
    else if (temperature >= 15)
        "mild"
    else
        "cold";
    return tier;
}

pub fn main() void {
    std.debug.print("{s} {s} {s}\n", .{ classify(32), classify(20), classify(5) });
}
