#version 460 core

int countDigits(int n) {
    int digits = 0;
    do {
        n /= 10;
        digits += 1;
    } while (n > 0);
    return digits; // countDigits(0) == 1
}
