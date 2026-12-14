base := 10;

addBase(x: int): int {
    return x + base;
}

caller(): int {
    base := 100;
    return addBase(5); # resolves module base = 10 -> 15
}
