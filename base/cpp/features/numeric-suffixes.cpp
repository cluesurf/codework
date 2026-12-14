#include <cstdint>
#include <iostream>

int main() {
    std::uint8_t small = 255u;
    auto wide = 1000LL;
    auto ratio = 0.5f;
    std::cout << sizeof(small) << ' ' << sizeof(wide) << ' ' << sizeof(ratio) << '\n';
}
