function count_digits(n) {
    var digits = 0;
    do {
        n = n div 10;
        digits += 1;
    } until (n == 0);
    return digits;
}
