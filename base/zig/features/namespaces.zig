const std = @import("std");

const csv = struct {
    pub fn format(allocator: std.mem.Allocator, items: []const []const u8) ![]u8 {
        return std.mem.join(allocator, ",", items);
    }
};

const tsv = struct {
    pub fn format(allocator: std.mem.Allocator, items: []const []const u8) ![]u8 {
        return std.mem.join(allocator, "\t", items);
    }
};

pub fn main() !void {
    var buffer: [64]u8 = undefined;
    var fixed = std.heap.FixedBufferAllocator.init(&buffer);
    const fields = [_][]const u8{ "a", "b" };
    std.debug.print("{s}\n{s}\n", .{
        try csv.format(fixed.allocator(), &fields),
        try tsv.format(fixed.allocator(), &fields),
    });
}
