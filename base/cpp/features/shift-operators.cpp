#include <cstdint>
#include <iostream>

int main() {
    int leftShift = 3 << 2;
    std::int32_t arithmeticRight = std::int32_t{-16} >> 2;
    std::uint32_t logicalRight = static_cast<std::uint32_t>(std::int32_t{-16}) >> 2;

    std::cout << leftShift << ' ' << arithmeticRight << ' ' << logicalRight << '\n';
}
