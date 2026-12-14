lineTotal(unitPrice: int, quantity: int): int {
    return unitPrice * quantity;
}

compute(): int {
    return lineTotal(15, 3); # 45
}
