const std = @import("std");

var probe_count: u32 = 0;

fn safeDivides(divisor: u32, dividend: u32) bool {
    return divisor != 0 and (dividend % divisor == 0);
}

fn probeSideEffect() bool {
    probe_count += 1;
    return true;
}

pub fn main() void {
    const divides_zero = safeDivides(0, 10);
    const skipped = true or probeSideEffect();
    std.debug.print("divides={any} skipped={any} probes={d}\n", .{
        divides_zero,
        skipped,
        probe_count,
    });
}
