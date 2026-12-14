#include <iostream>

namespace stats {
    int min(int a, int b) { return a < b ? a : b; }
    int max(int a, int b) { return a > b ? a : b; }
    int abs(int x) { return x < 0 ? -x : x; }
}

int main() {
    using stats::min;
    using stats::max;
    // abs(-3); // compile error: stats::abs was not selectively imported
    std::cout << min(3, 7) << ' ' << max(3, 7) << '\n';
}
