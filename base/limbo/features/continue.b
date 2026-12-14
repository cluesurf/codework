sumPositive(): int {
    items := array[] of {3, -1, 4, -2, 5};
    total := 0;
    for (i := 0; i < len items; i++) {
        if (items[i] < 0) {
            continue;
        }
        total += items[i];
    }
    return total; # 12
}
