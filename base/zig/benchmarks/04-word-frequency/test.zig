const std = @import("std");
const code = @import("code.zig");

pub fn main(init: std.process.Init) !void {
    const allocator = init.gpa;
    const io = init.io;
    const args = try init.minimal.args.toSlice(init.arena.allocator());

    if (args.len < 2) {
        try std.Io.File.stderr().writeStreamingAll(io, "Usage: main <input_file> [top_n]\n");
        std.process.exit(1);
    }

    const file_path = args[1];
    const top_n: usize = if (args.len > 2)
        try std.fmt.parseInt(usize, args[2], 10)
    else
        10;

    const bytes = try std.Io.Dir.cwd().readFileAlloc(io, file_path, allocator, .unlimited);
    defer allocator.free(bytes);

    const result = try code.countWords(allocator, bytes);
    defer allocator.free(result.entries);

    var stdout_buf: [8192]u8 = undefined;
    var stdout_writer = std.Io.File.stdout().writerStreaming(io, &stdout_buf);
    const stdout = &stdout_writer.interface;

    const limit = @min(top_n, result.entries.len);
    for (result.entries[0..limit]) |item| {
        try stdout.print("{s} {d}\n", .{ item.word, item.count });
    }
    try stdout.print("total {d} unique {d}\n", .{ result.total_words, result.unique_count });
    try stdout.flush();
}
