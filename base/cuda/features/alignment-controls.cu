#include <cstdint>
#include <cstdio>

struct alignas(64) CacheLineCounter {
    std::int64_t count = 0;
};

int main() {
    CacheLineCounter counter{1};
    auto address = reinterpret_cast<std::uintptr_t>(&counter);
    static_assert(alignof(CacheLineCounter) == 64);
    std::printf("align=%zu mod64=%zu\n", alignof(CacheLineCounter), static_cast<std::size_t>(address % 64));
}
