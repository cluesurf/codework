#include <cstdio>

template <typename... Ts>
__host__ __device__ constexpr int sumAll(Ts... values) {
    return (0 + ... + values);
}

template <typename... Ts>
__host__ __device__ constexpr bool allTrue(Ts... flags) {
    return (... && flags);
}

int main() {
    std::printf("%d %d %d\n", sumAll(1, 2, 3, 4), sumAll(), allTrue());
}
