int count_digits(int number) {
    int digits = 0;
    do {
        digits++;
        number /= 10;
    } while (number > 0);
    return digits;
}

int main() {
    write("%d %d\n", count_digits(0), count_digits(4096));
    return 0;
}
