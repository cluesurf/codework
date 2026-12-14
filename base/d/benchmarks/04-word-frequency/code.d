module code;

import std.algorithm : min, sort;

struct WordEntry {
    string word;
    ulong count;
}

struct WordFrequencyResult {
    WordEntry[] topEntries;
    ulong total;
    size_t unique;
}

WordFrequencyResult countWordFrequencies(const(ubyte)[] data, size_t topN) {
    ulong[string] counts;
    char[] wordBuf;
    wordBuf.reserve(128);
    ulong total = 0;

    void flushWord() {
        if (wordBuf.length == 0) {
            return;
        }
        string view = cast(string) wordBuf;
        if (auto existing = view in counts) {
            (*existing)++;
        } else {
            counts[view.idup] = 1;
        }
        total++;
        wordBuf.length = 0;
        wordBuf.assumeSafeAppend();
    }

    foreach (b; data) {
        if (b >= 'A' && b <= 'Z') {
            wordBuf ~= cast(char)(b + 32);
        } else if (b >= 'a' && b <= 'z') {
            wordBuf ~= cast(char) b;
        } else {
            flushWord();
        }
    }
    flushWord();

    WordEntry[] entries;
    entries.reserve(counts.length);
    foreach (word, count; counts) {
        entries ~= WordEntry(word, count);
    }

    entries.sort!((a, b) {
        if (a.count != b.count) {
            return a.count > b.count;
        }
        return a.word < b.word;
    });

    size_t printCount = min(topN, entries.length);
    return WordFrequencyResult(entries[0 .. printCount], total, counts.length);
}
