#include <cstdio>

__host__ __device__ int countDigits(int n) {
    int digits = 0;
    do {
        n /= 10;
        ++digits;
    } while (n != 0);
    return digits;
}

int main() {
    std::printf("%d %d\n", countDigits(0), countDigits(4096));
}
