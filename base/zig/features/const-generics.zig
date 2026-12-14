const std = @import("std");

fn FixedVec(comptime T: type, comptime N: usize) type {
    return struct {
        items: [N]T,

        const Self = @This();

        pub fn len(self: Self) usize {
            _ = self;
            return N;
        }

        pub fn head(self: Self) T {
            if (N == 0) @compileError("FixedVec.head requires N > 0");
            return self.items[0];
        }
    };
}

pub fn main() void {
    const vector: FixedVec(i32, 3) = .{ .items = .{ 1, 2, 3 } };
    std.debug.print("len={d} head={d}\n", .{ vector.len(), vector.head() });
}
