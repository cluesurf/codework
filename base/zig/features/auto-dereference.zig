const std = @import("std");

const Point = struct {
    x: i32,
    y: i32,

    pub fn sum(self: Point) i32 {
        return self.x + self.y;
    }
};

pub fn main() !void {
    const allocator = std.heap.page_allocator;
    const boxed: *Point = try allocator.create(Point);
    defer allocator.destroy(boxed);
    boxed.* = .{ .x = 3, .y = 4 };

    const local: Point = .{ .x = 10, .y = -2 };
    const local_ptr: *const Point = &local;
    std.debug.print("{d} {d}\n", .{ boxed.sum(), local_ptr.sum() });
}
