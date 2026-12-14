#include <bit>
#include <cstdint>
#include <iostream>
#include <tuple>

std::tuple<int, int, std::uint32_t> inspectBits(std::uint32_t value) {
    return {
        std::popcount(value),
        std::countl_zero(value),
        std::rotl(value, 4),
    };
}

int main() {
    auto [popcount, leadingZeros, rotated] = inspectBits(0x000000F5u);
    std::cout << popcount << ' ' << leadingZeros << " 0x"
              << std::hex << std::uppercase << rotated << '\n';
}
