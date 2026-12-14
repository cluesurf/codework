#include <cuda_runtime.h>
#include <cstdint>
#include <cstdio>

__global__ void writeAndReadStatus(
    volatile std::uint32_t* statusRegister,
    std::uint32_t* reads
) {
    if (threadIdx.x == 0) {
        *statusRegister = 0x1u;
        *statusRegister = 0x2u;
        reads[0] = *statusRegister;
        reads[1] = *statusRegister;
    }
}

int main() {
    std::uint32_t* statusRegister = nullptr;
    std::uint32_t* reads = nullptr;
    cudaMallocManaged(&statusRegister, sizeof(std::uint32_t));
    cudaMallocManaged(&reads, 2 * sizeof(std::uint32_t));
    writeAndReadStatus<<<1, 1>>>(statusRegister, reads);
    cudaDeviceSynchronize();
    std::printf("0x%x 0x%x\n", reads[0], reads[1]);
    cudaFree(statusRegister);
    cudaFree(reads);
}
