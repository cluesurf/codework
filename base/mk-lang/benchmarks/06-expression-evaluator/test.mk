import "./code"

export Main(sys: &System): Error!void {
    if sys.args.Len() < 2 {
        try sys.Print("Usage: test.mk <input_file>\n", ())
        return
    }

    let text = try sys.fs.ReadText(sys.alloc, sys.args[1])
    for raw in text.Lines() {
        let trimmed = raw.Trim()
        if trimmed.Len() == 0 || trimmed.StartsWith("#") {
            continue
        }
        let lineOut = try EvaluateLine(sys.alloc, &trimmed)
        try sys.Print("{line}\n", (line: lineOut))
    }
}
