const std = @import("std");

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

    var tokens = std.mem.tokenizeAny(u8, content, " \t\r\n");
    const size_token = tokens.next() orelse return error.InvalidInput;
    const size = try std.fmt.parseInt(usize, size_token, 10);
    if (size == 0) return error.InvalidInput;

    const count = size * size;
    const left = try allocator.alloc(f64, count);
    defer allocator.free(left);
    const right = try allocator.alloc(f64, count);
    defer allocator.free(right);
    const product = try allocator.alloc(f64, count);
    defer allocator.free(product);
    @memset(product, 0.0);

    for (left) |*slot| {
        const tok = tokens.next() orelse return error.InvalidInput;
        slot.* = try std.fmt.parseFloat(f64, tok);
    }
    for (right) |*slot| {
        const tok = tokens.next() orelse return error.InvalidInput;
        slot.* = try std.fmt.parseFloat(f64, tok);
    }

    for (0..size) |row| {
        const row_offset = row * size;
        for (0..size) |inner| {
            const scale = left[row_offset + inner];
            const right_offset = inner * size;
            for (0..size) |col| {
                product[row_offset + col] += scale * right[right_offset + col];
            }
        }
    }

    var trace: f64 = 0.0;
    for (0..size) |i| {
        trace += product[i * size + i];
    }

    var sum: f64 = 0.0;
    for (product) |val| {
        sum += val;
    }

    const mid = size / 2;
    const c00 = product[0];
    const cmid = product[mid * size + mid];
    const clast = product[count - 1];

    var stdout_buf: [4096]u8 = undefined;
    var stdout_writer = std.Io.File.stdout().writerStreaming(io, &stdout_buf);
    const stdout = &stdout_writer.interface;
    try stdout.print("size {d}\n", .{size});
    try stdout.print("trace {d:.6}\n", .{trace});
    try stdout.print("sum {d:.6}\n", .{sum});
    try stdout.print("corners {d:.6} {d:.6} {d:.6}\n", .{ c00, cmid, clast });
    try stdout.flush();
}
