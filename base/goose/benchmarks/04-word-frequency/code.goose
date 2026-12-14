// Authored from upstream Goose documentation awaiting maintainer execution verification.
// ASCII word frequency counter with deterministic count-desc and ASCII-asc sorting.

struct WordEntry {
    word: u8[>..],
    count: i64,
}

struct FrequencyResult {
    entries: WordEntry[>..],
    total_words: i64,
    unique_words: i64,
}

fn is_ascii_letter(b: u8) -> bool {
    return (b >= 65 && b <= 90) || (b >= 97 && b <= 122);
}

fn to_ascii_lower(b: u8) -> u8 {
    if b >= 65 && b <= 90 {
        return (b + 32) as! u8;
    }
    return b;
}

fn bytes_compare(a: u8[:], b: u8[:]) -> i32 {
    let min_len = if a.len < b.len { a.len } else { b.len };
    for i in 0..min_len {
        if a[i] < b[i] { return -1; }
        if a[i] > b[i] { return 1; }
    }
    if a.len < b.len { return -1; }
    if a.len > b.len { return 1; }
    return 0;
}

fn entry_comes_before(a: WordEntry, b: WordEntry) -> bool {
    if a.count != b.count {
        return a.count > b.count;
    }
    return bytes_compare(a.word, b.word) < 0;
}

fn fnv1a_hash(word: u8[:]) -> u64 {
    var h: u64 = 14695981039346656037;
    for i in 0..word.len {
        h = (h ^ (word[i] as u64)) * 1099511628211;
    }
    return h;
}

fn count_word_frequencies(data: u8[:]) -> FrequencyResult {
    var entries: WordEntry[>..] = [];
    var buckets: i32[>..] = [];
    var capacity: i64 = 1024;
    for _ in 0..capacity {
        buckets.push(-1);
    }

    var total_words: i64 = 0;
    var i: i64 = 0;
    while i < data.len {
        while i < data.len && !is_ascii_letter(data[i]) {
            i = i + 1;
        }
        if i >= data.len {
            break;
        }
        var current: u8[>..] = [];
        while i < data.len && is_ascii_letter(data[i]) {
            current.push(to_ascii_lower(data[i]));
            i = i + 1;
        }
        total_words = total_words + 1;

        if entries.len * 2 >= capacity {
            capacity = capacity * 2;
            buckets = [];
            for _ in 0..capacity {
                buckets.push(-1);
            }
            for e_idx in 0..entries.len {
                var slot = (fnv1a_hash(entries[e_idx].word) % (capacity as u64)) as i64;
                while buckets[slot] >= 0 {
                    slot = (slot + 1) % capacity;
                }
                buckets[slot] = e_idx as! i32;
            }
        }

        var slot = (fnv1a_hash(current) % (capacity as u64)) as i64;
        var found: i32 = -1;
        while buckets[slot] >= 0 {
            let idx = buckets[slot];
            if bytes_compare(entries[idx].word, current) == 0 {
                found = idx;
                break;
            }
            slot = (slot + 1) % capacity;
        }
        if found >= 0 {
            entries[found].count = entries[found].count + 1;
        } else {
            let new_idx = entries.len as! i32;
            entries.push(WordEntry { current, 1 });
            buckets[slot] = new_idx;
        }
    }

    // Heapsort entries in place by count descending then word ASCII ascending.
    let n = entries.len;
    var start = n / 2;
    while start > 0 {
        start = start - 1;
        var root_idx = start;
        while root_idx * 2 + 1 < n {
            var child = root_idx * 2 + 1;
            if child + 1 < n && entry_comes_before(entries[child], entries[child + 1]) {
                child = child + 1;
            }
            if entry_comes_before(entries[root_idx], entries[child]) {
                let tmp = entries[root_idx];
                entries[root_idx] = entries[child];
                entries[child] = tmp;
                root_idx = child;
            } else {
                break;
            }
        }
    }
    var end = n;
    while end > 1 {
        end = end - 1;
        let tmp = entries[end];
        entries[end] = entries[0];
        entries[0] = tmp;
        var root_idx: i64 = 0;
        while root_idx * 2 + 1 < end {
            var child = root_idx * 2 + 1;
            if child + 1 < end && entry_comes_before(entries[child], entries[child + 1]) {
                child = child + 1;
            }
            if entry_comes_before(entries[root_idx], entries[child]) {
                let swap_tmp = entries[root_idx];
                entries[root_idx] = entries[child];
                entries[child] = swap_tmp;
                root_idx = child;
            } else {
                break;
            }
        }
    }

    return FrequencyResult { entries, total_words, entries.len };
}
