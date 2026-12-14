fun sumOfSquares(): Int {
    let i: Int = 0;
    let total: Int = 0;
    repeat (5) {
        i += 1;
        total += i * i;
    }
    return total;
}
