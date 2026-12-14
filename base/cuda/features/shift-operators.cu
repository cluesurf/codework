#include <cstdint>
#include <cstdio>

int main() {
    int leftShift = 3 << 2;
    int arithmeticRight = -16 >> 2;
    std::uint32_t logicalRight = static_cast<std::uint32_t>(-16) >> 2;
    std::printf("%d %d %u\n", leftShift, arithmeticRight, logicalRight);
}
