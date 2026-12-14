#include <cstdio>

__host__ __device__ int addTenLocally(int amount) {
    amount = amount + 10;
    return amount;
}

int main() {
    int price = 50;
    int updated = addTenLocally(price);
    std::printf("returned=%d price=%d\n", updated, price);
}
