import "./code"

export Main(sys: &System): Error!void {
    if sys.args.Len() < 2 {
        try sys.Print("Usage: test.mk <input_file> [top_n]\n", ())
        return
    }

    var topN: i64 = 10
    if sys.args.Len() > 2 {
        topN = sys.ParseInt(sys.args[2]) catch 10
    }

    let raw = try sys.fs.ReadBytes(sys.alloc, sys.args[1])
    defer sys.alloc.FreeSlice(raw)

    let report = try CountWords(sys.alloc, raw, topN)
    for entry in report.top.Slice() {
        try sys.Print("{w} {c}\n", (w: entry.word, c: entry.count))
    }
    try sys.Print("total {t} unique {u}\n", (t: report.totalWords, u: report.uniqueWords))
}
