fun spin(n: Int): Int {
    let acc: Int = 0;
    let i: Int = 0;
    while (i < n) {
        acc += i;
        require(gasConsumed() <= 500, "out of gas");
        i += 1;
    }
    return acc;
}
