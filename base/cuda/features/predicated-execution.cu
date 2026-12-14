#include <cuda_runtime.h>
#include <cstdio>

__device__ int clampPositive(int x) {
    int result = 0;
    asm("{\n\t"
        ".reg .pred p;\n\t"
        "setp.gt.s32 p, %1, 0;\n\t"
        "selp.s32 %0, %1, 0, p;\n\t"
        "}" : "=r"(result) : "r"(x));
    return result;
}

__global__ void testPredicated(int* out) {
    out[0] = clampPositive(7);
    out[1] = clampPositive(-4);
}

int main() {
    int* out = nullptr;
    cudaMallocManaged(&out, 2 * sizeof(int));
    testPredicated<<<1, 1>>>(out);
    cudaDeviceSynchronize();
    std::printf("%d %d\n", out[0], out[1]);
    cudaFree(out);
}
