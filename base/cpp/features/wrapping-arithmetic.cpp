#include <cstdint>
#include <iostream>

constexpr std::uint8_t wrappingAdd(std::uint8_t left, std::uint8_t right) {
    return static_cast<std::uint8_t>(left + right);
}

constexpr std::uint8_t wrappingSub(std::uint8_t left, std::uint8_t right) {
    return static_cast<std::uint8_t>(left - right);
}

int main() {
    static_assert(wrappingAdd(250, 10) == 4);
    static_assert(wrappingSub(2, 5) == 253);
    std::cout << static_cast<int>(wrappingAdd(250, 10)) << ' '
              << static_cast<int>(wrappingSub(2, 5)) << '\n';
}
