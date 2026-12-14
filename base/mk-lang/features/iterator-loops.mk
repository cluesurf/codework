SumWordLengths(): int {
    words := ["ant", "bear", "cat"]
    var total := 0
    for word in words {
        total += word.Len()
    }
    return total
}

export Main(sys: &System): WriteError!void {
    total := SumWordLengths()
    try sys.Print("{total}\n", (total))
}
