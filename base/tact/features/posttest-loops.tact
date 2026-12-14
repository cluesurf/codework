fun countDigits(n: Int): Int {
    let current: Int = n;
    let digits: Int = 0;
    do {
        digits += 1;
        current = current / 10;
    } until (current == 0);
    return digits;
}
