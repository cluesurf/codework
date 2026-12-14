const std = @import("std");

pub fn main() !void {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    const args = try std.process.argsAlloc(allocator);
    defer std.process.argsFree(allocator, args);

    const limit: usize = if (args.len > 1)
        try std.fmt.parseInt(usize, args[1], 10)
    else
        1_000_000;

    const stdout = std.io.getStdOut().writer();
    if (limit < 2) {
        try stdout.writeAll("0 0 0\n");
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
}
