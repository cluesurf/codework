#include <cstdio>

__host__ __device__ bool safeDivides(int divisor, int dividend) {
    return divisor != 0 && (dividend % divisor == 0);
}

bool probeSideEffect(int& probeCount) {
    ++probeCount;
    return true;
}

int main() {
    int probeCount = 0;
    bool divisible = safeDivides(0, 10);
    bool skipped = true || probeSideEffect(probeCount);
    std::printf("divisible=%d skipped=%d probes=%d\n", divisible, skipped, probeCount);
}
