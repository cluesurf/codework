#include <cstdio>

__host__ __device__ int sumPositive(const int* items, int count) {
    int total = 0;
    for (int index = 0; index < count; ++index) {
        if (items[index] < 0) {
            continue;
        }
        total += items[index];
    }
    return total;
}

int main() {
    const int first[] = {3, -1, 4, -2, 5};
    const int second[] = {-5, -1};
    std::printf("%d %d\n", sumPositive(first, 5), sumPositive(second, 2));
}
