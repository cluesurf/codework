#include <cuda_runtime.h>
#include <cstdio>

int main() {
    int* values = nullptr;
    cudaMallocManaged(&values, 4 * sizeof(int));
    values[0] = 5;
    values[1] = 10;
    values[2] = 15;
    values[3] = 20;

    int sum = 0;
    for (int index = 0; index < 4; ++index) {
        sum += values[index];
    }

    cudaFree(values);
    values = nullptr;
    std::printf("sum=%d freed=%d\n", sum, values == nullptr);
}
