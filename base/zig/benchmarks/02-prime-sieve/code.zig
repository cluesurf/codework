const std = @import("std");

pub const SieveResult = struct {
    count: u64,
    last_prime: usize,
    sum: u64,
};

pub fn sieve(allocator: std.mem.Allocator, limit: usize) !SieveResult {
    if (limit < 2) {
        return .{ .count = 0, .last_prime = 0, .sum = 0 };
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

    return .{ .count = count, .last_prime = last_prime, .sum = sum };
}
