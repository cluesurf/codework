// DoubleValue scales an integer by a factor of two.
DoubleValue(n: int): int {
    return 2 * n // multiply n by 2 and return the product
}

export Main(sys: &System): WriteError!void {
    result := DoubleValue(21)
    try sys.Print("{result}\n", (result))
}
