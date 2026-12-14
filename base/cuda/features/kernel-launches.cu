#include <cuda_runtime.h>
#include <cstdio>

__global__ void scaleArray(int* data, int factor) {
    int globalId = blockIdx.x * blockDim.x + threadIdx.x;
    data[globalId] *= factor;
}

int main() {
    int* data = nullptr;
    cudaMallocManaged(&data, 8 * sizeof(int));
    for (int i = 0; i < 8; ++i) {
        data[i] = i + 1;
    }
    scaleArray<<<2, 4>>>(data, 3);
    cudaDeviceSynchronize();
    for (int i = 0; i < 8; ++i) {
        std::printf("%d%c", data[i], i == 7 ? '\n' : ' ');
    }
    cudaFree(data);
}
