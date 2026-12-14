const std = @import("std");
const code = @import("code.zig");

pub fn main(init: std.process.Init) !void {
    const allocator = init.gpa;
    const io = init.io;
    const args = try init.minimal.args.toSlice(init.arena.allocator());

    if (args.len < 2) {
        try std.Io.File.stderr().writeStreamingAll(io, "Usage: main <input_file>\n");
        std.process.exit(1);
    }

    const content = try std.Io.Dir.cwd().readFileAlloc(io, args[1], allocator, .unlimited);
    defer allocator.free(content);

    var arena = std.heap.ArenaAllocator.init(allocator);
    defer arena.deinit();

    var stdout_buf: [8192]u8 = undefined;
    var stdout_writer = std.Io.File.stdout().writerStreaming(io, &stdout_buf);
    const stdout = &stdout_writer.interface;

    var lines = std.mem.splitScalar(u8, content, '\n');
    while (lines.next()) |raw_line| {
        const line = std.mem.trim(u8, raw_line, " \t\r\n");
        if (line.len == 0 or line[0] == '#') continue;

        _ = arena.reset(.retain_capacity);
        if (code.evaluateLine(arena.allocator(), line)) |value| {
            const normalized = if (@abs(value) < 1e-12) 0.0 else value;
            try stdout.print("ok {d:.6}\n", .{normalized});
        } else |err| {
            const tag: []const u8 = switch (err) {
                error.SyntaxError => "syntax_error",
                error.UnboundVariable => "unbound_variable",
                error.UnknownFunction => "unknown_function",
                error.ArityMismatch => "arity_mismatch",
                error.DivisionByZero => "division_by_zero",
                error.OutOfMemory => return err,
            };
            try stdout.print("error {s}\n", .{tag});
        }
    }

    try stdout.flush();
}
