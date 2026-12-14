#include <cstdio>

struct LinearScale {
    int factor;
    int offset;

    __host__ __device__ int operator()(int input) const {
        return factor * input + offset;
    }
};

int main() {
    LinearScale scale{3, 2};
    std::printf("%d %d\n", scale(5), scale(0));
}
