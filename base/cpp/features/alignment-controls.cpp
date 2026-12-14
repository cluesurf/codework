#include <cstdint>
#include <iostream>

struct alignas(64) CacheLineCounter {
    std::uint64_t count = 0;
};

int main() {
    CacheLineCounter counter{1};
    bool aligned = reinterpret_cast<std::uintptr_t>(&counter) % 64 == 0;
    std::cout << "align=" << alignof(CacheLineCounter) << " mod64_zero=" << std::boolalpha << aligned << '\n';
}
