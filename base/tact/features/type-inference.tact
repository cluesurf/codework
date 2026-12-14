fun sumDoubled(): Int {
    let total = 0;
    let i = 1;
    while (i <= 3) {
        let doubled = i * 2;
        total += doubled;
        i += 1;
    }
    return total;
}
