const std = @import("std");
const code = @import("code.zig");

pub fn main(init: std.process.Init) !void {
    const allocator = init.gpa;
    const io = init.io;
    const args = try init.minimal.args.toSlice(init.arena.allocator());

    const limit: usize = if (args.len > 1)
        try std.fmt.parseInt(usize, args[1], 10)
    else
        1_000_000;

    const result = try code.sieve(allocator, limit);

    var stdout_buf: [4096]u8 = undefined;
    var stdout_writer = std.Io.File.stdout().writerStreaming(io, &stdout_buf);
    const stdout = &stdout_writer.interface;
    try stdout.print("{d} {d} {d}\n", .{ result.count, result.last_prime, result.sum });
    try stdout.flush();
}
