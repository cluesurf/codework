#include <cuda_runtime.h>
#include <cstdio>

// Separate-unit LTO build:
// nvcc -dlto -dc math_unit.cu -o math_unit.o
// nvcc -dlto math_unit.o main_unit.cu -o app
__device__ int double_val(int x) {
    return x * 2;
}

__global__ void runDouble(int* out) {
    *out = double_val(21);
}

int main() {
    int* out = nullptr;
    cudaMallocManaged(&out, sizeof(int));
    runDouble<<<1, 1>>>(out);
    cudaDeviceSynchronize();
    std::printf("%d\n", *out);
    cudaFree(out);
}
