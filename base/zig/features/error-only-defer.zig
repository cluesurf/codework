const std = @import("std");

fn createResource(allocator: std.mem.Allocator, fail: bool) !*i32 {
    const resource = try allocator.create(i32);
    errdefer {
        std.debug.print("errdefer rollback\n", .{});
        allocator.destroy(resource);
    }
    resource.* = 42;
    if (fail) return error.SetupFailed;
    return resource;
}

pub fn main() !void {
    const allocator = std.heap.page_allocator;
    const kept = try createResource(allocator, false);
    defer allocator.destroy(kept);
    const failed = createResource(allocator, true);
    std.debug.print("kept={d} failed={any}\n", .{ kept.*, failed });
}
