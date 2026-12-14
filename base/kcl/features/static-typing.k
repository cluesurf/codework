lineTotal = lambda unitPrice: int, quantity: int -> int {
    unitPrice * quantity
}

assert lineTotal(15, 3) == 45
# lineTotal("15", 3)  # compile error: expected int, got str
