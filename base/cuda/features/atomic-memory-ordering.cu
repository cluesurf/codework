#include <cuda/atomic>
#include <cuda_runtime.h>
#include <cstdio>
#include <new>

struct Channel {
    cuda::atomic<bool, cuda::thread_scope_device> ready{false};
    int payload = 0, observed = 0;
};

__global__ void releaseAcquireKernel(Channel* channel) {
    if (blockIdx.x == 0 && threadIdx.x == 0) {
        channel->payload = 42;
        channel->ready.store(true, cuda::memory_order_release);
    } else if (blockIdx.x == 1 && threadIdx.x == 0) {
        while (!channel->ready.load(cuda::memory_order_acquire)) {}
        channel->observed = channel->payload;
    }
}

int main() {
    void* storage = nullptr;
    cudaMallocManaged(&storage, sizeof(Channel));
    auto* channel = new (storage) Channel{};
    releaseAcquireKernel<<<2, 1>>>(channel);
    cudaDeviceSynchronize();
    std::printf("%d\n", channel->observed);
    cudaFree(storage);
}
