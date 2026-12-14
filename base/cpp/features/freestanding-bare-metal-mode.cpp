// Compile without libc or OS runtime:
// clang++ -std=c++20 -ffreestanding -fno-exceptions -fno-rtti -c mmio.cpp -o mmio.o
#include <cstdint>

extern "C" std::uint32_t add_mmio(std::uint32_t a, std::uint32_t b) noexcept {
    return a + b;
}

static_assert(sizeof(std::uint32_t) == 4);
