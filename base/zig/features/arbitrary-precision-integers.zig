const std = @import("std");

pub fn main() !void {
    const allocator = std.heap.page_allocator;

    var power = try std.math.big.int.Managed.initSet(allocator, 1);
    defer power.deinit();
    try power.shiftLeft(&power, 100);

    var factorial = try std.math.big.int.Managed.initSet(allocator, 1);
    defer factorial.deinit();
    var factor = try std.math.big.int.Managed.init(allocator);
    defer factor.deinit();
    for (2..31) |n| {
        try factor.set(n);
        try factorial.mul(&factorial, &factor);
    }

    const power_text = try power.toString(allocator, 10, .lower);
    defer allocator.free(power_text);
    const factorial_text = try factorial.toString(allocator, 10, .lower);
    defer allocator.free(factorial_text);
    std.debug.print("{s}\n{s}\n", .{ power_text, factorial_text });
}
