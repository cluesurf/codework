// Execute inline tests directly with: zig test built-in-test-blocks.zig
const std = @import("std");

fn add(left: i32, right: i32) i32 {
    return left + right;
}

test "adds integers" {
    try std.testing.expectEqual(@as(i32, 5), add(2, 3));
}
