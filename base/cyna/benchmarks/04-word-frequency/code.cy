struct WordEntry {
    word: string;
    count: i64;
}

struct WordStats {
    entries: List<WordEntry>;
    total_words: i64;
    unique_words: i64;
}

fn is_ascii_letter(b: u8): bool {
    return (b >= 65 && b <= 90) || (b >= 97 && b <= 122);
}

fn to_ascii_lower(b: u8): u8 {
    if b >= 65 && b <= 90 {
        return b + 32;
    }
    return b;
}

fn count_words(bytes: &List<u8>): WordStats {
    var counts: Map<string, i64> = Map<string, i64>.new();
    var current: List<u8> = List<u8>.new();
    var total_words: i64 = 0;

    var i: i64 = 0;
    while i < bytes.len() {
        const b: u8 = bytes[i];
        if is_ascii_letter(b) {
            current.push(to_ascii_lower(b));
        } else if current.len() > 0 {
            const word: string = string.from_ascii(&current);
            const prev: ?i64 = counts.get(word);
            const next: i64 = if prev != none { prev! + 1 } else { 1 };
            counts.set(word, next);
            total_words = total_words + 1;
            current.clear();
        }
        i = i + 1;
    }

    if current.len() > 0 {
        const word: string = string.from_ascii(&current);
        const prev: ?i64 = counts.get(word);
        const next: i64 = if prev != none { prev! + 1 } else { 1 };
        counts.set(word, next);
        total_words = total_words + 1;
    }

    var entries: List<WordEntry> = List<WordEntry>.new();
    for pair in counts.entries() {
        entries.push(WordEntry{ word: pair.key, count: pair.value });
    }

    entries.sort_by(fn(a: &WordEntry, b: &WordEntry): i32 {
        if a.count != b.count {
            return if b.count > a.count { 1 } else { -1 };
        }
        return a.word.compare(b.word);
    });

    const unique_words: i64 = entries.len();
    return WordStats{
        entries: entries,
        total_words: total_words,
        unique_words: unique_words,
    };
}
