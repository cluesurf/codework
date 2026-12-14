const std = @import("std");

const P6Header = struct {
    width: usize,
    height: usize,
    offset: usize,
};

fn isPnmSpace(ch: u8) bool {
    return ch == ' ' or ch == '\t' or ch == '\n' or ch == '\r';
}

fn parseP6Header(buffer: []const u8) !P6Header {
    var index: usize = 0;
    var tokens: [4][]const u8 = undefined;
    var token_count: usize = 0;

    while (token_count < 4 and index < buffer.len) {
        while (index < buffer.len and isPnmSpace(buffer[index])) : (index += 1) {}
        if (index < buffer.len and buffer[index] == '#') {
            while (index < buffer.len and buffer[index] != '\n') : (index += 1) {}
            continue;
        }
        const start = index;
        while (index < buffer.len and !isPnmSpace(buffer[index]) and buffer[index] != '#') : (index += 1) {}
        if (index > start) {
            tokens[token_count] = buffer[start..index];
            token_count += 1;
        }
    }

    if (token_count < 4 or !std.mem.eql(u8, tokens[0], "P6")) {
        return error.InvalidHeader;
    }
    const width = try std.fmt.parseInt(usize, tokens[1], 10);
    const height = try std.fmt.parseInt(usize, tokens[2], 10);
    const max_val = try std.fmt.parseInt(usize, tokens[3], 10);
    if (width == 0 or height == 0 or max_val != 255) {
        return error.InvalidHeader;
    }
    if (index + 1 > buffer.len) {
        return error.InvalidHeader;
    }
    return .{
        .width = width,
        .height = height,
        .offset = index + 1,
    };
}

fn clampCoord(value: isize, max_index: usize) usize {
    if (value < 0) return 0;
    const uval: usize = @intCast(value);
    return if (uval > max_index) max_index else uval;
}

const ResizeArgs = struct {
    gray: []const f64,
    resized: []f64,
    in_w: usize,
    in_h: usize,
    out_w: usize,
    out_h: usize,
};

fn resizeRows(args: ResizeArgs, y_start: usize, y_end: usize) void {
    const in_w = args.in_w;
    const in_h = args.in_h;
    const out_w = args.out_w;
    const out_h = args.out_h;

    for (y_start..y_end) |dy| {
        const sy: f64 = if (out_h > 1)
            @as(f64, @floatFromInt(dy * (in_h - 1))) / @as(f64, @floatFromInt(out_h - 1))
        else
            0.0;
        const y0: usize = @intFromFloat(@floor(sy));
        const y1: usize = @min(y0 + 1, in_h - 1);
        const fy: f64 = sy - @as(f64, @floatFromInt(y0));
        const one_minus_fy = 1.0 - fy;
        const row_y0 = y0 * in_w;
        const row_y1 = y1 * in_w;
        const dst_row = dy * out_w;

        for (0..out_w) |dx| {
            const sx: f64 = if (out_w > 1)
                @as(f64, @floatFromInt(dx * (in_w - 1))) / @as(f64, @floatFromInt(out_w - 1))
            else
                0.0;
            const x0: usize = @intFromFloat(@floor(sx));
            const x1: usize = @min(x0 + 1, in_w - 1);
            const fx: f64 = sx - @as(f64, @floatFromInt(x0));
            const one_minus_fx = 1.0 - fx;

            const v00 = args.gray[row_y0 + x0];
            const v10 = args.gray[row_y0 + x1];
            const v01 = args.gray[row_y1 + x0];
            const v11 = args.gray[row_y1 + x1];
            args.resized[dst_row + dx] =
                one_minus_fx * one_minus_fy * v00 +
                fx * one_minus_fy * v10 +
                one_minus_fx * fy * v01 +
                fx * fy * v11;
        }
    }
}

const BlurArgs = struct {
    resized: []const f64,
    blurred: []f64,
    width: usize,
    height: usize,
};

fn blurRows(args: BlurArgs, y_start: usize, y_end: usize) void {
    const weights = [_]f64{ 1.0, 4.0, 6.0, 4.0, 1.0 };
    const width = args.width;
    const height = args.height;
    const max_x = width - 1;
    const max_y = height - 1;

    for (y_start..y_end) |y| {
        const iy: isize = @intCast(y);
        const dst_row = y * width;
        for (0..width) |x| {
            const ix: isize = @intCast(x);
            var acc: f64 = 0.0;
            var ky: isize = -2;
            while (ky <= 2) : (ky += 1) {
                const sy = clampCoord(iy + ky, max_y);
                const wy = weights[@as(usize, @intCast(ky + 2))];
                const src_row = sy * width;
                var kx: isize = -2;
                while (kx <= 2) : (kx += 1) {
                    const sx = clampCoord(ix + kx, max_x);
                    const wx = weights[@as(usize, @intCast(kx + 2))];
                    acc += args.resized[src_row + sx] * wy * wx;
                }
            }
            args.blurred[dst_row + x] = acc / 256.0;
        }
    }
}

const SobelArgs = struct {
    blurred: []const f64,
    edges: []f64,
    width: usize,
    height: usize,
};

fn sobelRows(args: SobelArgs, y_start: usize, y_end: usize) void {
    const width = args.width;
    const height = args.height;
    const max_x = width - 1;
    const max_y = height - 1;

    for (y_start..y_end) |y| {
        const iy: isize = @intCast(y);
        const ym1 = clampCoord(iy - 1, max_y) * width;
        const y0 = y * width;
        const yp1 = clampCoord(iy + 1, max_y) * width;

        for (0..width) |x| {
            const ix: isize = @intCast(x);
            const xm1 = clampCoord(ix - 1, max_x);
            const xp1 = clampCoord(ix + 1, max_x);

            const gx =
                -args.blurred[ym1 + xm1] + args.blurred[ym1 + xp1] -
                2.0 * args.blurred[y0 + xm1] + 2.0 * args.blurred[y0 + xp1] -
                args.blurred[yp1 + xm1] + args.blurred[yp1 + xp1];
            const gy =
                -args.blurred[ym1 + xm1] - 2.0 * args.blurred[ym1 + x] - args.blurred[ym1 + xp1] +
                args.blurred[yp1 + xm1] + 2.0 * args.blurred[yp1 + x] + args.blurred[yp1 + xp1];
            args.edges[y0 + x] = std.math.hypot(gx, gy);
        }
    }
}

fn parallelRows(
    allocator: std.mem.Allocator,
    total_rows: usize,
    workers: usize,
    comptime func: anytype,
    args: anytype,
) !void {
    const active = @min(workers, total_rows);
    if (active <= 1) {
        func(args, 0, total_rows);
        return;
    }

    const threads = try allocator.alloc(std.Thread, active - 1);
    defer allocator.free(threads);

    const chunk = (total_rows + active - 1) / active;
    var spawned: usize = 0;
    errdefer for (threads[0..spawned]) |thread| thread.join();

    for (1..active) |worker_idx| {
        const start = @min(worker_idx * chunk, total_rows);
        const end = @min(start + chunk, total_rows);
        threads[worker_idx - 1] = try std.Thread.spawn(.{}, func, .{ args, start, end });
        spawned += 1;
    }

    func(args, 0, @min(chunk, total_rows));
    for (threads) |thread| thread.join();
}

pub fn main(init: std.process.Init) !void {
    const allocator = init.gpa;
    const io = init.io;
    const args = try init.minimal.args.toSlice(init.arena.allocator());

    if (args.len < 5) {
        try std.Io.File.stderr().writeStreamingAll(
            io,
            "Usage: main <input_ppm> <output_pgm> <out_width> <out_height> [workers]\n",
        );
        std.process.exit(1);
    }

    const input_path = args[1];
    const output_path = args[2];
    const out_w = try std.fmt.parseInt(usize, args[3], 10);
    const out_h = try std.fmt.parseInt(usize, args[4], 10);
    const workers: usize = if (args.len > 5)
        @max(@as(usize, 1), try std.fmt.parseInt(usize, args[5], 10))
    else
        1;

    if (out_w == 0 or out_h == 0) return error.InvalidDimensions;

    const raw = try std.Io.Dir.cwd().readFileAlloc(io, input_path, allocator, .unlimited);
    defer allocator.free(raw);

    const header = try parseP6Header(raw);
    const in_pixels = header.width * header.height;
    if (raw.len - header.offset < in_pixels * 3) return error.InvalidPayload;

    const gray = try allocator.alloc(f64, in_pixels);
    defer allocator.free(gray);
    for (0..in_pixels) |i| {
        const p = header.offset + i * 3;
        const r: f64 = @floatFromInt(raw[p]);
        const g: f64 = @floatFromInt(raw[p + 1]);
        const b: f64 = @floatFromInt(raw[p + 2]);
        gray[i] = 0.299 * r + 0.587 * g + 0.114 * b;
    }

    const out_pixels = out_w * out_h;
    const resized = try allocator.alloc(f64, out_pixels);
    defer allocator.free(resized);
    try parallelRows(allocator, out_h, workers, resizeRows, ResizeArgs{
        .gray = gray,
        .resized = resized,
        .in_w = header.width,
        .in_h = header.height,
        .out_w = out_w,
        .out_h = out_h,
    });

    const blurred = try allocator.alloc(f64, out_pixels);
    defer allocator.free(blurred);
    try parallelRows(allocator, out_h, workers, blurRows, BlurArgs{
        .resized = resized,
        .blurred = blurred,
        .width = out_w,
        .height = out_h,
    });

    const edges = try allocator.alloc(f64, out_pixels);
    defer allocator.free(edges);
    try parallelRows(allocator, out_h, workers, sobelRows, SobelArgs{
        .blurred = blurred,
        .edges = edges,
        .width = out_w,
        .height = out_h,
    });

    var min_val: f64 = std.math.inf(f64);
    var max_val: f64 = -std.math.inf(f64);
    for (edges) |mag| {
        if (mag < min_val) min_val = mag;
        if (mag > max_val) max_val = mag;
    }

    const pixels = try allocator.alloc(u8, out_pixels);
    defer allocator.free(pixels);

    const span = max_val - min_val;
    var min_byte: u8 = 255;
    var max_byte: u8 = 0;
    var pixel_sum: u64 = 0;

    for (edges, 0..) |mag, i| {
        const value: u8 = if (span < 1e-12)
            0
        else blk: {
            const scaled = @floor((mag - min_val) * 255.0 / span + 0.5);
            const clamped = std.math.clamp(scaled, 0.0, 255.0);
            break :blk @intFromFloat(clamped);
        };
        pixels[i] = value;
        if (value < min_byte) min_byte = value;
        if (value > max_byte) max_byte = value;
        pixel_sum += value;
    }

    const out_file = try std.Io.Dir.cwd().createFile(io, output_path, .{});
    defer out_file.close(io);
    var header_buf: [128]u8 = undefined;
    const pgm_header = try std.fmt.bufPrint(&header_buf, "P5\n{d} {d}\n255\n", .{ out_w, out_h });
    try out_file.writeStreamingAll(io, pgm_header);
    try out_file.writeStreamingAll(io, pixels);

    const mean = @as(f64, @floatFromInt(pixel_sum)) / @as(f64, @floatFromInt(out_pixels));
    var stdout_buf: [1024]u8 = undefined;
    var stdout_writer = std.Io.File.stdout().writerStreaming(io, &stdout_buf);
    try stdout_writer.interface.print(
        "dimensions {d}x{d} min {d} max {d} mean {d:.4} sum {d}\n",
        .{ out_w, out_h, min_byte, max_byte, mean, pixel_sum },
    );
    try stdout_writer.interface.flush();
}
