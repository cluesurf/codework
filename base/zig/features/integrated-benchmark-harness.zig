// Run benchmark test: zig test -O ReleaseFast integrated-benchmark-harness.zig
const std = @import("std");

fn sumTo100() u64 {
    var sum: u64 = 0;
    for (1..101) |n| sum += n;
    return sum;
}

test "BenchmarkSum100" {
    var timer = try std.time.Timer.start();
    const iterations: usize = 10_000;
    for (0..iterations) |_| std.mem.doNotOptimizeAway(sumTo100());
    const ns_per_op = timer.read() / iterations;
    std.debug.print("BenchmarkSum100: {d} ns/op\n", .{ns_per_op});
}
