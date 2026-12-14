#include <cstdio>

__host__ __device__ int sumNonZero(const int* items, int count) {
    int total = 0;
    for (int index = 0; index < count; ++index) {
        if (index + 8 < count) {
#ifdef __CUDA_ARCH__
            asm volatile("prefetch.global.L1 [%0];" :: "l"(items + index + 8));
#else
            __builtin_prefetch(items + index + 8, 0, 3);
#endif
        }
        if (items[index] != 0) [[likely]] {
            total += items[index];
        }
    }
    return total;
}

int main() {
    const int items[] = {3, 0, 5, 2, 0, 10};
    std::printf("%d\n", sumNonZero(items, 6));
}
