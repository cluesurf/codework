divmod(dividend, divisor: int): (int, int) {
    return (dividend / divisor, dividend % divisor);
}

run(): (int, int) {
    (quotient, remainder) := divmod(17, 5);
    return (quotient, remainder); # (3, 2)
}
