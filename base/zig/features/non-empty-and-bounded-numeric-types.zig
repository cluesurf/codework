const std = @import("std");

const Percentage = struct {
    value: u7,

    pub fn init(raw: u8) !Percentage {
        if (raw > 100) return error.OutOfRange;
        return .{ .value = @intCast(raw) };
    }
};

fn scaleScore(percent: Percentage) u8 {
    return percent.value;
}

pub fn main() !void {
    const valid = try Percentage.init(75);
    const invalid = Percentage.init(120);
    std.debug.print("{d} {any}\n", .{ scaleScore(valid), invalid });
}
