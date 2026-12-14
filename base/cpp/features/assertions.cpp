#include <cassert>
#include <iostream>

int positiveRatio(int numerator, int denominator) {
    assert(denominator > 0);
    return numerator / denominator;
}

int main() {
    std::cout << positiveRatio(10, 2) << '\n';
    // positiveRatio(10, 0) aborts with an assertion failure when NDEBUG is unset.
}
