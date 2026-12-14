const std = @import("std");
const code = @import("code.zig");

pub fn main(init: std.process.Init) !void {
    const allocator = init.gpa;
    const io = init.io;
    const args = try init.minimal.args.toSlice(init.arena.allocator());

    if (args.len < 4) {
        try std.Io.File.stderr().writeStreamingAll(io, "Usage: main <base_url> <jobs_file> <concurrency>\n");
        std.process.exit(1);
    }

    const endpoint = try code.parseEndpoint(args[1]);
    const concurrency = @max(@as(usize, 1), try std.fmt.parseInt(usize, args[3], 10));

    const content = try std.Io.Dir.cwd().readFileAlloc(io, args[2], allocator, .unlimited);
    defer allocator.free(content);

    var jobs: std.ArrayListUnmanaged(code.JobInput) = .empty;
    defer jobs.deinit(allocator);

    var lines = std.mem.splitScalar(u8, content, '\n');
    while (lines.next()) |raw_line| {
        const line = std.mem.trim(u8, raw_line, " \t\r\n");
        if (line.len == 0 or line[0] == '#') continue;
        var fields = std.mem.tokenizeAny(u8, line, " \t");
        const id = fields.next() orelse continue;
        const timeout_raw = fields.next() orelse continue;
        const timeout_ms = try std.fmt.parseInt(u64, timeout_raw, 10);
        try jobs.append(allocator, .{ .id = id, .timeout_ms = timeout_ms });
    }

    const results = try code.runJobs(allocator, io, endpoint, jobs.items, concurrency);
    defer allocator.free(results);

    var stdout_buf: [8192]u8 = undefined;
    var stdout_writer = std.Io.File.stdout().writerStreaming(io, &stdout_buf);
    const stdout = &stdout_writer.interface;
    var completed: u64 = 0;
    var failed: u64 = 0;
    var checksum: i64 = 0;

    for (results) |item| {
        switch (item.status) {
            .ok => {
                completed += 1;
                checksum += item.value;
                try stdout.print("{s} ok {d}\n", .{ item.id, item.value });
            },
            .http_error => {
                failed += 1;
                try stdout.print("{s} http_error {d}\n", .{ item.id, item.value });
            },
            .timeout => {
                failed += 1;
                try stdout.print("{s} timeout\n", .{item.id});
            },
        }
    }

    try stdout.print("completed {d} failed {d} checksum {d}\n", .{ completed, failed, checksum });
    try stdout.flush();
}
