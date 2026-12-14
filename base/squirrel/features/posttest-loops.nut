function count_digits(n) {
    local digits = 0;
    do {
        n = n / 10;
        digits++;
    } while (n > 0);
    return digits;
}

print(count_digits(0) + ", " + count_digits(4096) + "\n");
