#include <cstdint>
#include <cstdio>

template <typename T>
__host__ __device__ T addPair(T left, T right) {
    return left + right;
}

int main() {
    std::int32_t integerSum = addPair<std::int32_t>(4, 7);
    double floatSum = addPair<double>(1.5, 3.0);
    std::printf("%d (%zuB) %.1f (%zuB)\n", integerSum, sizeof(integerSum), floatSum, sizeof(floatSum));
}
