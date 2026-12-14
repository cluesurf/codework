#include <cstdio>

__host__ __device__ constexpr long long factorial(int n) {
    long long result = 1;
    for (int i = 2; i <= n; ++i) {
        result *= i;
    }
    return result;
}

constexpr long long FACT_6 = factorial(6);
static_assert(FACT_6 == 720);

int main() {
    std::printf("%lld\n", FACT_6);
}
