import code;
import std.conv : to;
import std.file : read;
import std.stdio : stderr, writefln;

int main(string[] args) {
    if (args.length < 2) {
        stderr.writeln("Usage: program <input_file> [top_n]");
        return 1;
    }

    string filePath = args[1];
    size_t topN = 10;
    if (args.length > 2) {
        long parsed = to!long(args[2]);
        topN = parsed > 0 ? cast(size_t) parsed : 0;
    }

    const(ubyte)[] data = cast(const(ubyte)[]) read(filePath);
    auto res = countWordFrequencies(data, topN);

    foreach (entry; res.topEntries) {
        writefln("%s %d", entry.word, entry.count);
    }
    writefln("total %d unique %d", res.total, res.unique);
    return 0;
}
