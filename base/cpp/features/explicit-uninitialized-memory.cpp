#include <array>
#include <bit>
#include <cstdint>
#include <iostream>

int main() {
    std::uint8_t scratch[4]; // intentionally uninitialized stack storage
    scratch[0] = 1;
    scratch[1] = 2;
    scratch[2] = 3;
    scratch[3] = 4;

    auto initialized = std::bit_cast<std::array<std::uint8_t, 4>>(scratch);
    int sum = 0;
    for (std::uint8_t value : initialized) sum += value;
    std::cout << sum << '\n';
}
