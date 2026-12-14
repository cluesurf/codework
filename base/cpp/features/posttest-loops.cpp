#include <iostream>

int count_digits(int n) {
    int digits = 0;
    do {
        n /= 10;
        ++digits;
    } while (n != 0);
    return digits;
}

int main() {
    std::cout << count_digits(0) << ' ' << count_digits(4096) << '\n';
}
