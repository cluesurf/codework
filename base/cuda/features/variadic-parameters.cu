#include <cstdio>

template <typename... Values>
__host__ __device__ int sumAll(Values... values) {
    return (0 + ... + values);
}

int main() {
    std::printf("%d %d\n", sumAll(1, 2, 3, 4), sumAll());
}
