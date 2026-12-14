#include <iostream>

/**
 * Doubles an integer value.
 *
 * @param n Input integer to multiply by two.
 * @return Twice the input value.
 */
int doubleValue(int n) {
    return n * 2;
}

int main() {
    std::cout << doubleValue(6) << '\n';
}
