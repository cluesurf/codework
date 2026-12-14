import std.algorithm : min, sort;
import std.conv : to;
import std.file : read;
import std.stdio : stderr, writefln;

struct WordEntry {
    string word;
    ulong count;
}

void main(string[] args) {
    if (args.length < 2) {
        stderr.writeln("Usage: program <input_file> [top_n]");
        return;
    }

    string filePath = args[1];
    size_t topN = 10;
    if (args.length > 2) {
        long parsed = to!long(args[2]);
        topN = parsed > 0 ? cast(size_t) parsed : 0;
    }

    const(ubyte)[] data = cast(const(ubyte)[]) read(filePath);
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
    foreach (entry; entries[0 .. printCount]) {
        writefln("%s %d", entry.word, entry.count);
    }
    writefln("total %d unique %d", total, counts.length);
}
