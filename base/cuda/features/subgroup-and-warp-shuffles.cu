#include <cuda_runtime.h>
#include <cstdio>

__device__ int sumSubgroup4(int laneValue) {
    unsigned int mask = 0x0000000Fu;
    laneValue += __shfl_down_sync(mask, laneValue, 2, 4);
    laneValue += __shfl_down_sync(mask, laneValue, 1, 4);
    return laneValue;
}

__global__ void reduceFourLanes(int* out) {
    int sum = sumSubgroup4(static_cast<int>(threadIdx.x) + 1);
    if (threadIdx.x == 0) {
        *out = sum;
    }
}

int main() {
    int* out = nullptr;
    cudaMallocManaged(&out, sizeof(int));
    reduceFourLanes<<<1, 4>>>(out);
    cudaDeviceSynchronize();
    std::printf("%d\n", *out);
    cudaFree(out);
}
