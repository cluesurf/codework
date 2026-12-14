#include <cstdio>

__host__ __device__ int lineTotal(int unitPrice, int quantity) {
    return unitPrice * quantity;
}

int main() {
    // lineTotal("15", 3); // Compile-time type mismatch error
    std::printf("%d\n", lineTotal(15, 3));
}
