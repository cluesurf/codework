count_digits(n: int): int {
    digits := 0;
    do {
        n /= 10;
        digits++;
    } while (n > 0);
    return digits; # count_digits(0) == 1
}
