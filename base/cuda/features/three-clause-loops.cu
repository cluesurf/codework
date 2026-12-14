#include <cstdio>

__host__ __device__ int sumPowersBelow(int limit) {
    int total = 0;
    for (int x = 1; x < limit; x *= 2) {
        total += x;
    }
    return total;
}

int main() {
    std::printf("%d %d\n", sumPowersBelow(100), sumPowersBelow(10));
}
