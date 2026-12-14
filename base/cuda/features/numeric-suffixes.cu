#include <cstdint>
#include <cstdio>

int main() {
    std::uint8_t small = 255u;
    auto wide = 1000LL;
    auto ratio = 0.5f;
    static_assert(sizeof(small) == 1 && sizeof(wide) == 8 && sizeof(ratio) == 4);
    std::printf("%zu %zu %zu\n", sizeof(small), sizeof(wide), sizeof(ratio));
}
