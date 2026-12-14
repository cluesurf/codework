SharedTotal(): int {
    var score := 10
    ref_a := &score
    ref_b := &score
    // Writing `score = 20` while ref_a or ref_b is live fails with E0502.
    total := *ref_a + *ref_b
    score = 20
    return total + score - 20
}

export Main(sys: &System): WriteError!void {
    result := SharedTotal()
    try sys.Print("{result}\n", (result))
}
