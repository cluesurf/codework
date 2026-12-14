int count_digits (int value) {
    int remaining = value < 0 ? -value : value;
    int digits = 0;
    do {
        digits++;
        remaining /= 10;
    } while (remaining > 0);
    return digits;
}

void main () {
    print ("%d %d\n", count_digits (0), count_digits (4096));
}
