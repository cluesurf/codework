#include <iostream>

bool safeDivides(int divisor, int dividend) {
    return divisor != 0 && (dividend % divisor == 0);
}

int main() {
    int probeCount = 0;
    auto probeSideEffect = [&]() {
        ++probeCount;
        return true;
    };
    bool divides = safeDivides(0, 10);
    bool skipped = true || probeSideEffect();
    std::cout << std::boolalpha << divides << ' ' << skipped
              << " probeCount=" << probeCount << '\n';
}
