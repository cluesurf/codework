#include <cstdint>
#include <iostream>

union FloatBits {
    float f;
    std::uint32_t bits;
};

int main() {
    FloatBits value{.f = 1.0f};
    std::cout << std::hex << "0x" << value.bits << std::dec << " size=" << sizeof(FloatBits) << '\n';
}
