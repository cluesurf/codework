#include <cuda_runtime.h>
#include <cstdio>

__global__ void reverseBlock(const int* input, int* output) {
    __shared__ int scratch[4];
    int tid = threadIdx.x;
    scratch[tid] = input[tid];
    __syncthreads();
    output[tid] = scratch[3 - tid];
}

int main() {
    int* input = nullptr;
    int* output = nullptr;
    cudaMallocManaged(&input, 4 * sizeof(int));
    cudaMallocManaged(&output, 4 * sizeof(int));
    for (int i = 0; i < 4; ++i) {
        input[i] = (i + 1) * 10;
    }
    reverseBlock<<<1, 4>>>(input, output);
    cudaDeviceSynchronize();
    std::printf("%d %d %d %d\n", output[0], output[1], output[2], output[3]);
    cudaFree(input);
    cudaFree(output);
}
