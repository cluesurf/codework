#include <cstdio>

__host__ __device__ int sumNonZero(const int* items, int count) {
    int total = 0;
    for (int index = 0; index < count; ++index) {
        if (items[index] == 0)
            ;
        else
            total += items[index];
    }
    return total;
}

int main() {
    const int first[] = {0, 4, 0, 6};
    const int second[] = {0, 0};
    std::printf("%d %d\n", sumNonZero(first, 4), sumNonZero(second, 2));
}
