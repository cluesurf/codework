const std = @import("std");

pub const WordEntry = struct {
    word: []const u8,
    count: u64,
};

pub const FrequencyResult = struct {
    entries: []WordEntry,
    total_words: u64,
    unique_count: usize,
};

fn compareEntries(_: void, lhs: WordEntry, rhs: WordEntry) bool {
    if (lhs.count != rhs.count) return lhs.count > rhs.count;
    return std.mem.order(u8, lhs.word, rhs.word) == .lt;
}

pub fn countWords(allocator: std.mem.Allocator, bytes: []u8) !FrequencyResult {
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

    return .{
        .entries = entries,
        .total_words = total_words,
        .unique_count = unique_count,
    };
}
