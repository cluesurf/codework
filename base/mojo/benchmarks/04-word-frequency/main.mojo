from std.sys import argv
from std.collections import Dict, List
from std.algorithm import sort


@fieldwise_init
struct WordEntry(Copyable, Movable):
    var word: String
    var count: Int


fn cmp_entry(a: WordEntry, b: WordEntry) -> Bool:
    if a.count != b.count:
        return a.count > b.count
    return a.word < b.word


fn main() raises:
    var args = argv()
    if len(args) < 2:
        raise Error("Usage: program <input_file> [top_n]")

    var file_path = String(args[1])
    var top_n = 10
    if len(args) > 2:
        top_n = atol(args[2])
        if top_n < 0:
            top_n = 0

    var data: List[UInt8]
    with open(file_path, "r") as handle:
        data = handle.read_bytes()

    var counts = Dict[String, Int]()
    var current = String()
    var total = 0

    for i in range(len(data)):
        var b = data[i]
        if (b >= 65 and b <= 90) or (b >= 97 and b <= 122):
            var lower = b + 32 if b <= 90 else b
            current += chr(Int(lower))
        elif len(current) > 0:
            var existing = counts.get(current)
            if existing:
                counts[current] = existing.value() + 1
            else:
                counts[current] = 1
            total += 1
            current = String()

    if len(current) > 0:
        var existing = counts.get(current)
        if existing:
            counts[current] = existing.value() + 1
        else:
            counts[current] = 1
        total += 1

    var unique = len(counts)
    var entries = List[WordEntry](capacity=unique)
    for key in counts.keys():
        entries.append(WordEntry(key[], counts[key[]]))

    sort[cmp_entry](entries)

    var limit = top_n if top_n < len(entries) else len(entries)
    var out = String()
    for i in range(limit):
        out += entries[i].word + " " + String(entries[i].count) + "\n"
    out += "total " + String(total) + " unique " + String(unique)
    print(out)
