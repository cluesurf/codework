const std = @import("std");

fn joinWithDash(allocator: std.mem.Allocator, left: []const u8, right: []const u8) ![]u8 {
    return std.fmt.allocPrint(allocator, "{s}-{s}", .{ left, right });
}

pub fn main() !void {
    var large_buf: [64]u8 = undefined;
    var small_buf: [2]u8 = undefined;
    var large_fba = std.heap.FixedBufferAllocator.init(&large_buf);
    var small_fba = std.heap.FixedBufferAllocator.init(&small_buf);
    const joined = try joinWithDash(large_fba.allocator(), "foo", "bar");
    const failed = joinWithDash(small_fba.allocator(), "foo", "bar");
    std.debug.print("{s} {any}\n", .{ joined, failed });
}
