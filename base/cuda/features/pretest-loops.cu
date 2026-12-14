#include <cstdio>

__host__ __device__ int halvings(int n) {
    int steps = 0;
    while (n > 1) {
        n /= 2;
        ++steps;
    }
    return steps;
}

int main() {
    std::printf("%d %d\n", halvings(16), halvings(1));
}
