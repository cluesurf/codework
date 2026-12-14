#include <cstdio>

struct DividesOp {
    __host__ __device__ bool operator()(int a, int b) const {
        return a != 0 && (b % a) == 0;
    }
};

struct InfixLeft {
    int value;
};

constexpr DividesOp divides{};

__host__ __device__ InfixLeft operator<(int left, DividesOp) { return {left}; }
__host__ __device__ bool operator>(InfixLeft left, int right) { return divides(left.value, right); }

int main() {
    std::printf("%s %s\n", (3 <divides> 12) ? "true" : "false", (5 <divides> 12) ? "true" : "false");
}
