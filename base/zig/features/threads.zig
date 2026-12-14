const std = @import("std");

fn sumSlice(values: []const i32, output: *i32) void {
    var total: i32 = 0;
    for (values) |value| total += value;
    output.* = total;
}

fn threadedSum(left: []const i32, right: []const i32) !i32 {
    var left_total: i32 = 0;
    var right_total: i32 = 0;
    const left_thread = try std.Thread.spawn(.{}, sumSlice, .{ left, &left_total });
    const right_thread = try std.Thread.spawn(.{}, sumSlice, .{ right, &right_total });
    left_thread.join();
    right_thread.join();
    return left_total + right_total;
}

pub fn main() !void {
    const first = [_]i32{ 1, 2, 3 };
    const second = [_]i32{ 4, 5, 6 };
    std.debug.print("{d}\n", .{try threadedSum(&first, &second)});
}
