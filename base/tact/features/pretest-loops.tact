fun halvings(n: Int): Int {
    let current: Int = n;
    let steps: Int = 0;
    while (current > 1) {
        current = current / 2;
        steps += 1;
    }
    return steps;
}
