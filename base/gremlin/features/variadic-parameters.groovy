int sumAll(int... values) {
    int total = 0
    for (int v : values) {
        total += v
    }
    return total
}

assert sumAll(1, 2, 3, 4) == 10
