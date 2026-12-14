#include <cuda/atomic>
#include <cuda_runtime.h>
#include <cstdio>

__global__ void releaseAcquireKernel(
    cuda::atomic<bool, cuda::thread_scope_device>* ready,
    int* payload,
    int* observed
) {
    if (blockIdx.x == 0 && threadIdx.x == 0) {
        *payload = 42;
        ready->store(true, cuda::memory_order_release);
    } else if (blockIdx.x == 1 && threadIdx.x == 0) {
        while (!ready->load(cuda::memory_order_acquire)) {}
        *observed = *payload;
    }
}

int main() {
    cuda::atomic<bool, cuda::thread_scope_device>* ready = nullptr;
    int* payload = nullptr;
    int* observed = nullptr;
    cudaMallocManaged(&ready, sizeof(*ready));
    cudaMallocManaged(&payload, sizeof(int));
    cudaMallocManaged(&observed, sizeof(int));
    ready->store(false, cuda::memory_order_relaxed);
    releaseAcquireKernel<<<2, 1>>>(ready, payload, observed);
    cudaDeviceSynchronize();
    std::printf("%d\n", *observed);
    cudaFree(ready);
    cudaFree(payload);
    cudaFree(observed);
}
