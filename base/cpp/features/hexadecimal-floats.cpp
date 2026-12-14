#include <iostream>

int main() {
    constexpr double exact_half_plus = 0x1.8p-1;
    constexpr double sixteen = 0x1.0p4;
    static_assert(exact_half_plus == 0.75 && sixteen == 16.0);
    std::cout << exact_half_plus << ' ' << sixteen << '\n';
}
