export struct WordCount {
    word: String
    count: i64
}

export struct FrequencyReport {
    top: List<WordCount>
    totalWords: i64
    uniqueWords: i64
}

export CountWords(alloc: &Allocator, data: &[u8], topN: i64): AllocError!FrequencyReport {
    var counts = Map<String, i64>.New(alloc)
    defer counts.Free()
    var totalWords: i64 = 0
    var buf = List<u8>.New(alloc)
    defer buf.Free()

    var i: i64 = 0
    while i < data.Len() {
        let b = data[i]
        if b >= 65 && b <= 90 {
            try buf.Push(b + 32)
        } else if b >= 97 && b <= 122 {
            try buf.Push(b)
        } else if buf.Len() > 0 {
            let word = try String.FromBytes(alloc, buf.Slice())
            let prev = counts.Get(word) catch 0
            try counts.Set(word, prev + 1)
            totalWords += 1
            buf.Clear()
        }
        i += 1
    }

    if buf.Len() > 0 {
        let word = try String.FromBytes(alloc, buf.Slice())
        let prev = counts.Get(word) catch 0
        try counts.Set(word, prev + 1)
        totalWords += 1
    }

    var entries = List<WordCount>.New(alloc)
    for entry in counts.Entries() {
        try entries.Push(WordCount{ word: entry.key, count: entry.value })
    }

    entries.SortBy((a: &WordCount, b: &WordCount): i64 => {
        if a.count != b.count {
            if b.count > a.count { return 1 }
            return -1
        }
        return a.word.Compare(&b.word)
    })

    let uniqueWords = entries.Len()
    var limit = topN
    if limit < 0 { limit = 0 }
    if limit > uniqueWords { limit = uniqueWords }

    var top = List<WordCount>.New(alloc)
    var k: i64 = 0
    while k < limit {
        try top.Push(entries[k])
        k += 1
    }

    return FrequencyReport{
        top: top,
        totalWords: totalWords,
        uniqueWords: uniqueWords,
    }
}
