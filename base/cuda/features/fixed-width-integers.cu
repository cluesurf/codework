#include <cstdint>
#include <cstdio>

int main() {
    std::int8_t small = 127;
    std::uint16_t port = 65535;
    std::int64_t counter = 1000000000000LL;
    static_assert(sizeof(small) == 1 && sizeof(port) == 2 && sizeof(counter) == 8);
    std::printf(
        "i8=%d(%zuB) u16=%u(%zuB) i64=%lld(%zuB)\n",
        small, sizeof(small), port, sizeof(port), static_cast<long long>(counter), sizeof(counter)
    );
}
