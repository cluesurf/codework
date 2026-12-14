#include <cstdio>

constexpr int base = 10;

__host__ __device__ int addBase(int x) {
    return x + base;
}

int runWithLocalBase() {
    int base = 100;
    (void)base;
    return addBase(5);
}

int main() {
    std::printf("%d\n", runWithLocalBase());
}
