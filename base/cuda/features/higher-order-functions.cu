#include <cstdio>

template <typename UnaryFn>
__host__ __device__ int applyTwice(UnaryFn fn, int value) {
    return fn(fn(value));
}

int main() {
    int first = applyTwice([](int x) { return x + 3; }, 4);
    int second = applyTwice([](int x) { return x * 2; }, 3);
    std::printf("%d %d\n", first, second);
}
