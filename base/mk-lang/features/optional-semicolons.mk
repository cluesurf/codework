// Newlines end statements in Mk with no semicolons required.
SumPair(a: int, b: int): int {
    left := a + 1
    right := b + 1
    return left + right
}

export Main(sys: &System): WriteError!void {
    total := SumPair(4, 9)
    try sys.Print("{total}\n", (total))
}
