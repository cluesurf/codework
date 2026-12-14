const std = @import("std");
const c = @cImport(@cInclude("fenv.h"));

fn divideStrict(numerator: f64, denominator: f64) f64 {
    @setFloatMode(.strict);
    return numerator / denominator;
}

pub fn main() void {
    var one: f64 = 1.0;
    var three: f64 = 3.0;
    _ = c.fesetround(c.FE_DOWNWARD);
    const down = divideStrict(one, three);
    _ = c.fesetround(c.FE_UPWARD);
    const up = divideStrict(one, three);
    _ = c.fesetround(c.FE_TONEAREST);
    std.debug.print("down<up={any} ulp={e}\n", .{ down < up, up - down });
}
