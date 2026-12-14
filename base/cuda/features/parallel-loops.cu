#include <cuda_runtime.h>
#include <cstdio>

__global__ void parallelSquare(const int* xs, int* ys, int count) {
    int index = blockIdx.x * blockDim.x + threadIdx.x;
    if (index < count) {
        ys[index] = xs[index] * xs[index];
    }
}

int main() {
    constexpr int count = 6;
    int* xs = nullptr;
    int* ys = nullptr;
    cudaMallocManaged(&xs, count * sizeof(int));
    cudaMallocManaged(&ys, count * sizeof(int));
    for (int i = 0; i < count; ++i) {
        xs[i] = i + 1;
    }
    parallelSquare<<<1, count>>>(xs, ys, count);
    cudaDeviceSynchronize();
    std::printf("%d %d %d %d %d %d\n", ys[0], ys[1], ys[2], ys[3], ys[4], ys[5]);
    cudaFree(xs);
    cudaFree(ys);
}
