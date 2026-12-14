#include <cstdint>
#include <cstdio>

union FloatBits {
    float f;
    std::uint32_t bits;
};

int main() {
    FloatBits value{};
    value.f = 1.0f;
    static_assert(sizeof(FloatBits) == 4);
    std::printf("0x%08X size=%zu\n", value.bits, sizeof(FloatBits));
}
