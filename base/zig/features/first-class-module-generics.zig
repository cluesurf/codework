const std = @import("std");

const IntSumMonoid = struct {
    pub const Element = i32;
    pub const empty: i32 = 0;
    pub fn combine(left: i32, right: i32) i32 {
        return left + right;
    }
};

fn foldAll(comptime Monoid: type, items: []const Monoid.Element) Monoid.Element {
    var acc = Monoid.empty;
    for (items) |item| acc = Monoid.combine(acc, item);
    return acc;
}

pub fn main() void {
    const values = [_]i32{ 2, 3, 5 };
    std.debug.print("{d}\n", .{foldAll(IntSumMonoid, &values)});
}
