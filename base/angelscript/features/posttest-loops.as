int countDigits(int n) {
    int digits = 0;
    do {
        n /= 10;
        digits++;
    } while (n != 0);
    return digits;
}

void main() {
    print(countDigits(0) + " " + countDigits(4096) + "\n");
}
