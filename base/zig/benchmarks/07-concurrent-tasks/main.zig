const std = @import("std");

const JobInput = struct {
    id: []const u8,
    timeout_ms: u64,
};

const JobStatus = enum {
    ok,
    http_error,
    timeout,
};

const JobResult = struct {
    id: []const u8,
    status: JobStatus,
    value: i64,
};

const EndpointTarget = union(enum) {
    ip: std.Io.net.IpAddress,
    host: struct {
        name: std.Io.net.HostName,
        port: u16,
    },
};

const Endpoint = struct {
    target: EndpointTarget,
    host_header: []const u8,
    base_path: []const u8,
};

const WorkerContext = struct {
    io: std.Io,
    endpoint: Endpoint,
    jobs: []const JobInput,
    results: []JobResult,
    next_index: *std.atomic.Value(usize),
};

fn parseEndpoint(base_url: []const u8) !Endpoint {
    var rest = base_url;
    if (std.mem.startsWith(u8, rest, "http://")) {
        rest = rest["http://".len..];
    }

    var authority = rest;
    var base_path: []const u8 = "";
    if (std.mem.findScalar(u8, rest, '/')) |slash| {
        authority = rest[0..slash];
        base_path = std.mem.trimEnd(u8, rest[slash..], "/");
    }

    var host = authority;
    var port: u16 = 80;
    if (std.mem.findScalarLast(u8, authority, ':')) |colon| {
        host = authority[0..colon];
        port = try std.fmt.parseInt(u16, authority[colon + 1 ..], 10);
    }

    const target: EndpointTarget = if (std.Io.net.IpAddress.parse(host, port)) |address|
        .{ .ip = address }
    else |_|
        .{ .host = .{
            .name = try std.Io.net.HostName.init(host),
            .port = port,
        } };

    return .{
        .target = target,
        .host_header = authority,
        .base_path = base_path,
    };
}

fn setSocketTimeout(handle: std.posix.socket_t, timeout_ms: i64) !void {
    const clamped: i64 = if (timeout_ms < 1) 1 else timeout_ms;
    const tv = std.posix.timeval{
        .sec = @intCast(@divTrunc(clamped, 1000)),
        .usec = @intCast(@rem(clamped, 1000) * 1000),
    };
    const bytes = std.mem.toBytes(tv);
    try std.posix.setsockopt(handle, std.posix.SOL.SOCKET, std.posix.SO.RCVTIMEO, &bytes);
    try std.posix.setsockopt(handle, std.posix.SOL.SOCKET, std.posix.SO.SNDTIMEO, &bytes);
}

fn asciiLower(ch: u8) u8 {
    return if (ch >= 'A' and ch <= 'Z') ch + 32 else ch;
}

fn containsIgnoreCase(haystack: []const u8, needle: []const u8) bool {
    if (needle.len == 0) return true;
    if (needle.len > haystack.len) return false;
    var i: usize = 0;
    while (i + needle.len <= haystack.len) : (i += 1) {
        var matched = true;
        for (needle, 0..) |nc, j| {
            if (asciiLower(haystack[i + j]) != asciiLower(nc)) {
                matched = false;
                break;
            }
        }
        if (matched) return true;
    }
    return false;
}

fn decodeChunked(raw: []const u8, out: []u8) ?[]const u8 {
    var src_idx: usize = 0;
    var dst_idx: usize = 0;
    while (src_idx < raw.len) {
        const crlf = std.mem.findPos(u8, raw, src_idx, "\r\n") orelse return null;
        var size_slice = std.mem.trim(u8, raw[src_idx..crlf], " \t");
        if (std.mem.findScalar(u8, size_slice, ';')) |semi| {
            size_slice = size_slice[0..semi];
        }
        const chunk_size = std.fmt.parseInt(usize, size_slice, 16) catch return null;
        src_idx = crlf + 2;
        if (chunk_size == 0) return out[0..dst_idx];
        if (src_idx + chunk_size > raw.len or dst_idx + chunk_size > out.len) return null;
        @memcpy(out[dst_idx .. dst_idx + chunk_size], raw[src_idx .. src_idx + chunk_size]);
        dst_idx += chunk_size;
        src_idx += chunk_size;
        if (src_idx + 2 <= raw.len and raw[src_idx] == '\r' and raw[src_idx + 1] == '\n') {
            src_idx += 2;
        }
    }
    return out[0..dst_idx];
}

fn connectEndpoint(io: std.Io, endpoint: Endpoint) !std.Io.net.Stream {
    return switch (endpoint.target) {
        .ip => |*address| address.connect(io, .{ .mode = .stream }),
        .host => |host| host.name.connect(io, host.port, .{ .mode = .stream }),
    };
}

fn executeJob(io: std.Io, endpoint: Endpoint, job: JobInput) JobResult {
    const deadline_ms = std.Io.Clock.awake.now(io).toMilliseconds() + @as(i64, @intCast(job.timeout_ms));

    const stream = connectEndpoint(io, endpoint) catch {
        return .{ .id = job.id, .status = .timeout, .value = 0 };
    };
    defer stream.close(io);

    const initial_remaining = deadline_ms - std.Io.Clock.awake.now(io).toMilliseconds();
    if (initial_remaining <= 0) {
        return .{ .id = job.id, .status = .timeout, .value = 0 };
    }
    setSocketTimeout(stream.socket.handle, initial_remaining) catch {
        return .{ .id = job.id, .status = .timeout, .value = 0 };
    };

    var req_buf: [1024]u8 = undefined;
    const request = std.fmt.bufPrint(
        &req_buf,
        "GET {s}/job/{s} HTTP/1.1\r\nHost: {s}\r\nConnection: close\r\n\r\n",
        .{ endpoint.base_path, job.id, endpoint.host_header },
    ) catch {
        return .{ .id = job.id, .status = .timeout, .value = 0 };
    };

    var write_buf: [1024]u8 = undefined;
    var stream_writer = stream.writer(io, &write_buf);
    stream_writer.interface.writeAll(request) catch {
        return .{ .id = job.id, .status = .timeout, .value = 0 };
    };
    stream_writer.interface.flush() catch {
        return .{ .id = job.id, .status = .timeout, .value = 0 };
    };

    var resp_buf: [16384]u8 = undefined;
    var total_read: usize = 0;
    while (total_read < resp_buf.len) {
        const remaining = deadline_ms - std.Io.Clock.awake.now(io).toMilliseconds();
        if (remaining <= 0) {
            return .{ .id = job.id, .status = .timeout, .value = 0 };
        }
        setSocketTimeout(stream.socket.handle, remaining) catch {
            return .{ .id = job.id, .status = .timeout, .value = 0 };
        };
        var iov = [_][]u8{resp_buf[total_read..]};
        const n = stream.read(io, &iov) catch {
            return .{ .id = job.id, .status = .timeout, .value = 0 };
        };
        if (n == 0) break;
        total_read += n;
    }

    const response = resp_buf[0..total_read];
    const header_end = std.mem.find(u8, response, "\r\n\r\n") orelse {
        return .{ .id = job.id, .status = .timeout, .value = 0 };
    };
    const headers = response[0..header_end];
    const raw_body = response[header_end + 4 ..];

    const first_line_end = std.mem.find(u8, headers, "\r\n") orelse headers.len;
    const status_line = headers[0..first_line_end];
    const first_space = std.mem.findScalar(u8, status_line, ' ') orelse {
        return .{ .id = job.id, .status = .timeout, .value = 0 };
    };
    var code_start = first_space + 1;
    while (code_start < status_line.len and status_line[code_start] == ' ') : (code_start += 1) {}
    var code_end = code_start;
    while (code_end < status_line.len and status_line[code_end] >= '0' and status_line[code_end] <= '9') : (code_end += 1) {}

    const status_code = std.fmt.parseInt(i64, status_line[code_start..code_end], 10) catch {
        return .{ .id = job.id, .status = .timeout, .value = 0 };
    };
    if (status_code != 200) {
        return .{ .id = job.id, .status = .http_error, .value = status_code };
    }

    var decoded_buf: [4096]u8 = undefined;
    const body = if (containsIgnoreCase(headers, "transfer-encoding:") and containsIgnoreCase(headers, "chunked"))
        decodeChunked(raw_body, &decoded_buf) orelse raw_body
    else
        raw_body;

    const trimmed = std.mem.trim(u8, body, " \t\r\n");
    const parsed_value = std.fmt.parseInt(i64, trimmed, 10) catch {
        return .{ .id = job.id, .status = .timeout, .value = 0 };
    };
    return .{ .id = job.id, .status = .ok, .value = parsed_value };
}

fn workerMain(ctx: WorkerContext) void {
    while (true) {
        const index = ctx.next_index.fetchAdd(1, .monotonic);
        if (index >= ctx.jobs.len) return;
        ctx.results[index] = executeJob(ctx.io, ctx.endpoint, ctx.jobs[index]);
    }
}

fn compareResults(_: void, lhs: JobResult, rhs: JobResult) bool {
    return std.mem.order(u8, lhs.id, rhs.id) == .lt;
}

pub fn main(init: std.process.Init) !void {
    const allocator = init.gpa;
    const io = init.io;
    const args = try init.minimal.args.toSlice(init.arena.allocator());

    if (args.len < 4) {
        try std.Io.File.stderr().writeStreamingAll(io, "Usage: main <base_url> <jobs_file> <concurrency>\n");
        std.process.exit(1);
    }

    const endpoint = try parseEndpoint(args[1]);
    const concurrency = @max(@as(usize, 1), try std.fmt.parseInt(usize, args[3], 10));

    const content = try std.Io.Dir.cwd().readFileAlloc(io, args[2], allocator, .unlimited);
    defer allocator.free(content);

    var jobs: std.ArrayListUnmanaged(JobInput) = .empty;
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

    const results = try allocator.alloc(JobResult, jobs.items.len);
    defer allocator.free(results);

    var next_index = std.atomic.Value(usize).init(0);
    const worker_count = @min(concurrency, jobs.items.len);
    const context = WorkerContext{
        .io = io,
        .endpoint = endpoint,
        .jobs = jobs.items,
        .results = results,
        .next_index = &next_index,
    };

    if (worker_count > 1) {
        const threads = try allocator.alloc(std.Thread, worker_count - 1);
        defer allocator.free(threads);
        var spawned: usize = 0;
        errdefer for (threads[0..spawned]) |thread| thread.join();
        for (0..worker_count - 1) |i| {
            threads[i] = try std.Thread.spawn(.{}, workerMain, .{context});
            spawned += 1;
        }
        workerMain(context);
        for (threads) |thread| thread.join();
    } else if (worker_count == 1) {
        workerMain(context);
    }

    std.mem.sort(JobResult, results, {}, compareResults);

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
