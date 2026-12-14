const std = @import("std");

fn findDivisor(buffer: []u8, numbers: []const u32, divisor: u32) ![]const u8 {
    const result: []const u8 = for (numbers) |value| {
        if (value % divisor == 0) {
            break try std.fmt.bufPrint(buffer, "found:{d}", .{value});
        }
    } else "none";
    return result;
}

pub fn main() !void {
    var buffer: [32]u8 = undefined;
    const with_match = [_]u32{ 3, 6, 7 };
    const without_match = [_]u32{ 3, 5, 7 };
    const empty = [_]u32{};
    std.debug.print("{s} ", .{try findDivisor(&buffer, &with_match, 2)});
    std.debug.print("{s} ", .{try findDivisor(&buffer, &without_match, 2)});
    std.debug.print("{s}\n", .{try findDivisor(&buffer, &empty, 2)});
}
