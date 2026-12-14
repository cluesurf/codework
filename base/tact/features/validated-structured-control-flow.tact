fun structuredSum(limit: Int): Int {
    let total: Int = 0;
    let i: Int = 0;
    while (i < limit) {
        if (i % 2 == 0) {
            total += i;
        }
        i += 1;
    }
    return total;
}
