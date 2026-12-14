const std = @import("std");

pub fn main(init: std.process.Init) !void {
    const allocator = init.gpa;
    const io = init.io;
    const args = try init.minimal.args.toSlice(init.arena.allocator());

    const limit: usize = if (args.len > 1)
        try std.fmt.parseInt(usize, args[1], 10)
    else
        1_000_000;

    var stdout_buf: [4096]u8 = undefined;
    var stdout_writer = std.Io.File.stdout().writerStreaming(io, &stdout_buf);
    const stdout = &stdout_writer.interface;
    if (limit < 2) {
        try stdout.writeAll("0 0 0\n");
        try stdout.flush();
        return;
    }

    const is_prime = try allocator.alloc(u8, limit + 1);
    defer allocator.free(is_prime);
    @memset(is_prime, 1);
    is_prime[0] = 0;
    is_prime[1] = 0;

    var p: usize = 2;
    while (p <= limit / p) : (p += 1) {
        if (is_prime[p] != 0) {
            var multiple: usize = p * p;
            while (multiple <= limit) : (multiple += p) {
                is_prime[multiple] = 0;
            }
        }
    }

    var count: u64 = 0;
    var last_prime: usize = 0;
    var sum: u64 = 0;
    var index: usize = 2;
    while (index <= limit) : (index += 1) {
        if (is_prime[index] != 0) {
            count += 1;
            last_prime = index;
            sum += @as(u64, index);
        }
    }

    try stdout.print("{d} {d} {d}\n", .{ count, last_prime, sum });
    try stdout.flush();
}
