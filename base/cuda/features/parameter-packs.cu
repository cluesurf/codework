#include <cstddef>
#include <cstdio>

template <typename... Ts>
__host__ __device__ constexpr std::size_t countTypes(Ts...) {
    return sizeof...(Ts);
}

int main() {
    std::printf("%zu %zu\n", countTypes(1, "a", true), countTypes());
}
