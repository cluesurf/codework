#include <cuda_runtime.h>
#include <cstdio>

__constant__ int uniformBias;

__global__ void addBias(int* values) {
    __shared__ int tile[4];
    int tid = threadIdx.x;
    tile[tid] = values[tid] + uniformBias;
    __syncthreads();
    values[tid] = tile[tid];
}

int main() {
    int bias = 10;
    cudaMemcpyToSymbol(uniformBias, &bias, sizeof(int));
    int* values = nullptr;
    cudaMallocManaged(&values, 4 * sizeof(int));
    for (int i = 0; i < 4; ++i) {
        values[i] = i + 1;
    }
    addBias<<<1, 4>>>(values);
    cudaDeviceSynchronize();
    std::printf("%d %d %d %d\n", values[0], values[1], values[2], values[3]);
    cudaFree(values);
}
