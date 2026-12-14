LineTotal(unit_price: int, quantity: int): int {
    return unit_price * quantity
}

export Main(sys: &System): WriteError!void {
    total := LineTotal(15, 3)
    // LineTotal("15", 3) is rejected at compile time (E0301)
    try sys.Print("{total}\n", (total))
}
