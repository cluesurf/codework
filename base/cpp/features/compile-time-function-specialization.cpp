#include <iostream>

template <int Exponent>
constexpr long long power_fixed(long long base) {
    if constexpr (Exponent == 0) {
        return 1;
    } else {
        return base * power_fixed<Exponent - 1>(base);
    }
}

int main() {
    std::cout << power_fixed<3>(4) << ' ' << power_fixed<5>(2) << '\n';
}
