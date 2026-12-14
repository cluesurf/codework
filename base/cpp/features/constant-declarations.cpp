#include <iostream>

constexpr int MAX_RETRIES = 3;

constexpr int totalAttempts(int extra) {
    return MAX_RETRIES + extra;
}

int main() {
    static_assert(totalAttempts(2) == 5);
    std::cout << totalAttempts(2) << '\n';
}
