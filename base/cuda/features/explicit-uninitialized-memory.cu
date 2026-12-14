#include <array>
#include <bit>
#include <cstdint>
#include <cstdio>

int main() {
    std::uint8_t scratch[4];
    scratch[0] = 1;
    scratch[1] = 2;
    scratch[2] = 3;
    scratch[3] = 4;

    auto initialized = std::bit_cast<std::array<std::uint8_t, 4>>(scratch);
    int total = 0;
    for (std::uint8_t byte : initialized) {
        total += byte;
    }
    std::printf("%d\n", total);
}
