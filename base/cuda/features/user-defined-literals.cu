#include <cstdio>

struct Meters {
    long long amount;
    __host__ __device__ constexpr Meters operator+(Meters other) const {
        return {amount + other.amount};
    }
};

__host__ __device__ constexpr Meters operator""_km(unsigned long long value) {
    return {static_cast<long long>(value) * 1000};
}

__host__ __device__ constexpr Meters operator""_m(unsigned long long value) {
    return {static_cast<long long>(value)};
}

int main() {
    constexpr Meters total = 3_km + 500_m;
    std::printf("%lld %lld\n", (3_km).amount, total.amount);
}
