#include <cuda_runtime.h>
#include <cstdio>

__global__ void addScaled(
    int* __restrict__ output,
    const int* __restrict__ input,
    int scale,
    int length
) {
    int index = blockIdx.x * blockDim.x + threadIdx.x;
    if (index < length) {
        output[index] += input[index] * scale;
    }
}

int main() {
    int* output = nullptr;
    int* input = nullptr;
    cudaMallocManaged(&output, 4 * sizeof(int));
    cudaMallocManaged(&input, 4 * sizeof(int));
    for (int i = 0; i < 4; ++i) {
        output[i] = i + 1;
        input[i] = (i + 1) * 5;
    }
    addScaled<<<1, 4>>>(output, input, 2, 4);
    cudaDeviceSynchronize();
    std::printf("%d %d %d %d\n", output[0], output[1], output[2], output[3]);
    cudaFree(output);
    cudaFree(input);
}
