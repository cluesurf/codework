Summarize(): int {
    count := 42
    scores := [1.5, 2.5]
    return count + scores.Len()
}

export Main(sys: &System): WriteError!void {
    total := Summarize()
    try sys.Print("{total}\n", (total))
}
