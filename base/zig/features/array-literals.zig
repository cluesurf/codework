const std = @import("std");

fn inspectPrimes() struct { usize, u32, u32 } {
    const primes = [_]u32{ 2, 3, 5, 7, 11 };
    return .{ primes.len, primes[0], primes[primes.len - 1] };
}

pub fn main() void {
    const length, const first, const last = inspectPrimes();
    std.debug.print("({d}, {d}, {d})\n", .{ length, first, last });
}
