// Run coverage-guided fuzzing natively: zig test --fuzz fuzz.zig
const std = @import("std");

fn parsePort(input: []const u8) ?u16 {
    return std.fmt.parseInt(u16, input, 10) catch null;
}

fn fuzzParsePort(_: void, input: []const u8) !void {
    _ = parsePort(input);
}

test "fuzz parsePort" {
    try std.testing.fuzz({}, fuzzParsePort, .{});
}
