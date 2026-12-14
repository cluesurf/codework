sumPowersOfTwo(): int {
    total := 0;
    for (x := 1; x < 100; x *= 2) {
        total += x;
    }
    return total; # 127
}
