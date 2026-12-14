#include <cstdio>

auto makeAdder(int step) {
    return [step] __host__ __device__ (int value) {
        return value + step;
    };
}

int main() {
    auto addFive = makeAdder(5);
    std::printf("%d %d\n", addFive(7), makeAdder(10)(3));
}
