const std = @import("std");

fn addPair(comptime T: type, left: T, right: T) T {
    return left + right;
}

pub fn main() void {
    const int_sum = addPair(i32, 4, 7);
    const float_sum = addPair(f64, 1.5, 3.0);
    std.debug.print("{d} ({d}B) {d:.1} ({d}B)\n", .{
        int_sum,
        @sizeOf(@TypeOf(int_sum)),
        float_sum,
        @sizeOf(@TypeOf(float_sum)),
    });
}
