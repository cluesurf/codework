SumDoubled(): int {
    items := [1, 2, 3]
    var total := 0
    for item in items {
        doubled := item * 2
        total += doubled
    }
    return total
}

export Main(sys: &System): WriteError!void {
    result := SumDoubled()
    try sys.Print("{result}\n", (result))
}
