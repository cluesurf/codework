#include <cstdint>
#include <cstdio>

__host__ __device__ std::uint8_t wrappingAdd(std::uint8_t left, std::uint8_t right) {
    return static_cast<std::uint8_t>(left + right);
}

__host__ __device__ std::uint8_t wrappingSub(std::uint8_t left, std::uint8_t right) {
    return static_cast<std::uint8_t>(left - right);
}

int main() {
    std::printf("%u %u\n", wrappingAdd(250, 10), wrappingSub(2, 5));
}
