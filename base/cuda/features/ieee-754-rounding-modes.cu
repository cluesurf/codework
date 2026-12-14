#include <cuda_runtime.h>
#include <cstdio>

__global__ void directedRoundingKernel(double* bounds) {
    bounds[0] = __ddiv_rd(1.0, 3.0); // Round toward negative infinity
    bounds[1] = __ddiv_ru(1.0, 3.0); // Round toward positive infinity
}

int main() {
    double* bounds = nullptr;
    cudaMallocManaged(&bounds, 2 * sizeof(double));
    directedRoundingKernel<<<1, 1>>>(bounds);
    cudaDeviceSynchronize();
    std::printf("ordered=%d ulp=%.3e\n", bounds[0] < bounds[1], bounds[1] - bounds[0]);
    cudaFree(bounds);
}
