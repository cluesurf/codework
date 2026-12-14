#include <cuda_runtime.h>
#include <cstdint>
#include <cstdio>

struct BitStats {
    int popcount;
    int leadingZeros;
    std::uint32_t rotateLeft4;
};

__global__ void inspectBits(std::uint32_t value, BitStats* out) {
    out->popcount = __popc(value);
    out->leadingZeros = __clz(static_cast<int>(value));
    out->rotateLeft4 = __funnelshift_l(value, value, 4);
}

int main() {
    BitStats* stats = nullptr;
    cudaMallocManaged(&stats, sizeof(BitStats));
    inspectBits<<<1, 1>>>(0x000000F5u, stats);
    cudaDeviceSynchronize();
    std::printf("pop=%d clz=%d rol4=0x%08X\n", stats->popcount, stats->leadingZeros, stats->rotateLeft4);
    cudaFree(stats);
}
