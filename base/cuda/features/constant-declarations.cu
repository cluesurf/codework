#include <cstdio>

constexpr int MAX_RETRIES = 3;

__host__ __device__ constexpr int totalAttempts(int extra) {
    return MAX_RETRIES + extra;
}

int main() {
    static_assert(totalAttempts(2) == 5);
    std::printf("%d\n", totalAttempts(2));
}
