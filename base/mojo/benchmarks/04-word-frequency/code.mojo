from std.collections import Dict, List
from std.algorithm import sort


@fieldwise_init
struct WordEntry(Copyable, Movable):
    var word: String
    var count: Int


@fieldwise_init
struct WordFrequencyResult(Movable):
    var entries: List[WordEntry]
    var total: Int
    var unique: Int


fn cmp_entry(a: WordEntry, b: WordEntry) -> Bool:
    if a.count != b.count:
        return a.count > b.count
    return a.word < b.word


fn count_words(data: List[UInt8]) raises -> WordFrequencyResult:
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
    return WordFrequencyResult(entries^, total, unique)
