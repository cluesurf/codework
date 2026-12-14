#include <cstdint>
#include <cstdio>

__host__ __device__ std::uint32_t codePoint(char32_t scalar) {
    return static_cast<std::uint32_t>(scalar);
}

int main() {
    char letter = 'A';
    char32_t omega = U'\u03A9';
    std::printf("%u %u\n", codePoint(static_cast<char32_t>(letter)), codePoint(omega));
}
