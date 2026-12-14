#include <cassert>
#include <cstdio>

__host__ __device__ int positiveRatio(int numerator, int denominator) {
    assert(denominator > 0);
    return numerator / denominator;
}

int main() {
    std::printf("%d\n", positiveRatio(10, 2));
}
