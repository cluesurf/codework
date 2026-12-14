const std = @import("std");

threadlocal var counter: u32 = 0;

fn worker(steps: u32, result: *u32) void {
    for (0..steps) |_| {
        counter += 1;
    }
    result.* = counter;
}

pub fn main() !void {
    var result_a: u32 = 0;
    var result_b: u32 = 0;
    const thread_a = try std.Thread.spawn(.{}, worker, .{ @as(u32, 3), &result_a });
    const thread_b = try std.Thread.spawn(.{}, worker, .{ @as(u32, 7), &result_b });
    thread_a.join();
    thread_b.join();
    std.debug.print("a={d} b={d} main={d}\n", .{ result_a, result_b, counter });
}
