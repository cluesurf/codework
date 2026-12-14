#include <cuda_runtime.h>
#include <cstdio>

__global__ void neighborSum(const int* input, int* output) {
    __shared__ int buf[4];
    int tid = threadIdx.x;
    buf[tid] = input[tid];
    __syncthreads();
    output[tid] = buf[tid] + buf[(tid + 1) % 4];
}

int main() {
    int* input = nullptr;
    int* output = nullptr;
    cudaMallocManaged(&input, 4 * sizeof(int));
    cudaMallocManaged(&output, 4 * sizeof(int));
    for (int i = 0; i < 4; ++i) {
        input[i] = i + 1;
    }
    neighborSum<<<1, 4>>>(input, output);
    cudaDeviceSynchronize();
    std::printf("%d %d %d %d\n", output[0], output[1], output[2], output[3]);
    cudaFree(input);
    cudaFree(output);
}
