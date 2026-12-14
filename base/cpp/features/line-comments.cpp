#include <iostream>

// Doubles the supplied integer and returns the scaled result.
int doubleValue(int n) {
    return n * 2; // multiply input by 2
}

int main() {
    std::cout << doubleValue(6) << ' ' << doubleValue(-3) << '\n';
}
