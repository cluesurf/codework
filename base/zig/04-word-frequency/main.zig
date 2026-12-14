const std = @import("std");

const WordEntry = struct {
    word: []const u8,
    count: u64,
};

fn compareEntries(_: void, lhs: WordEntry, rhs: WordEntry) bool {
    if (lhs.count != rhs.count) return lhs.count > rhs.count;
    return std.mem.order(u8, lhs.word, rhs.word) == .lt;
}

pub fn main() !void {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    const args = try std.process.argsAlloc(allocator);
    defer std.process.argsFree(allocator, args);

    if (args.len < 2) {
        try std.io.getStdErr().writeAll("Usage: main <input_file> [top_n]\n");
        std.process.exit(1);
    }

    const file_path = args[1];
    const top_n: usize = if (args.len > 2)
        try std.fmt.parseInt(usize, args[2], 10)
    else
        10;

    const bytes = try std.fs.cwd().readFileAlloc(allocator, file_path, std.math.maxInt(usize));
    defer allocator.free(bytes);

    var counts: std.StringHashMapUnmanaged(u64) = .{};
    defer counts.deinit(allocator);

    var total_words: u64 = 0;
    var index: usize = 0;
    while (index < bytes.len) {
        const ch = bytes[index];
        const is_upper = ch >= 'A' and ch <= 'Z';
        const is_lower = ch >= 'a' and ch <= 'z';
        if (!is_upper and !is_lower) {
            index += 1;
            continue;
        }
        const start = index;
        while (index < bytes.len) {
            const c = bytes[index];
            if (c >= 'A' and c <= 'Z') {
                bytes[index] = c + 32;
                index += 1;
            } else if (c >= 'a' and c <= 'z') {
                index += 1;
            } else {
                break;
            }
        }
        const word = bytes[start..index];
        const entry = try counts.getOrPut(allocator, word);
        if (entry.found_existing) {
            entry.value_ptr.* += 1;
        } else {
            entry.value_ptr.* = 1;
        }
        total_words += 1;
    }

    const unique_count = counts.count();
    const entries = try allocator.alloc(WordEntry, unique_count);
    defer allocator.free(entries);

    var iter = counts.iterator();
    var out_idx: usize = 0;
    while (iter.next()) |kv| {
        entries[out_idx] = .{
            .word = kv.key_ptr.*,
            .count = kv.value_ptr.*,
        };
        out_idx += 1;
    }

    std.mem.sort(WordEntry, entries, {}, compareEntries);

    var buffered = std.io.bufferedWriter(std.io.getStdOut().writer());
    const stdout = buffered.writer();

    const limit = @min(top_n, entries.len);
    for (entries[0..limit]) |item| {
        try stdout.print("{s} {d}\n", .{ item.word, item.count });
    }
    try stdout.print("total {d} unique {d}\n", .{ total_words, unique_count });
    try buffered.flush();
}
