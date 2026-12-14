#include <cstdio>

// Compute twice the supplied integer value on host or GPU device.
__host__ __device__ int doubleValue(int n) {
    return 2 * n; // Multiply the input by 2 directly
}

int main() {
    std::printf("%d %d\n", doubleValue(6), doubleValue(-3));
}
