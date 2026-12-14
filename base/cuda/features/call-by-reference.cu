#include <cstdio>

__host__ __device__ void swapValues(int& left, int& right) {
    int saved = left;
    left = right;
    right = saved;
}

int main() {
    int alpha = 10;
    int beta = 25;
    swapValues(alpha, beta);
    std::printf("alpha=%d beta=%d\n", alpha, beta);
}
