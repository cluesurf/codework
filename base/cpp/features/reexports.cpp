#include <iostream>

namespace math_internal {
    int clamp(int x, int lo, int hi) {
        if (x < lo) return lo;
        if (x > hi) return hi;
        return x;
    }
}

namespace prelude {
    using math_internal::clamp;
}

int main() {
    using prelude::clamp;
    std::cout << clamp(15, 0, 10) << ' ' << clamp(-2, 0, 10) << '\n';
}
