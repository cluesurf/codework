#include <cuda_runtime.h>
#include <cstdint>
#include <cstdio>

__device__ std::uint64_t addAsm(std::uint64_t a, std::uint64_t b) {
    std::uint64_t result = 0;
    asm("add.u64 %0, %1, %2;" : "=l"(result) : "l"(a), "l"(b));
    return result;
}

__global__ void runAddAsm(std::uint64_t a, std::uint64_t b, std::uint64_t* out) {
    *out = addAsm(a, b);
}

int main() {
    std::uint64_t* out = nullptr;
    cudaMallocManaged(&out, sizeof(std::uint64_t));
    runAddAsm<<<1, 1>>>(19ULL, 23ULL, out);
    cudaDeviceSynchronize();
    std::printf("%llu\n", static_cast<unsigned long long>(*out));
    cudaFree(out);
}
