#include <cmath>
#include <cstdio>
#include <cstdlib>
#include <vector>

#include "code.cu"

static void check_cuda(cudaError_t status, const char *context) {
    if (status != cudaSuccess) {
        std::fprintf(stderr, "CUDA error at %s: %s\n", context, cudaGetErrorString(status));
        std::exit(1);
    }
}

int main(int argc, char **argv) {
    int count = (argc > 1) ? std::atoi(argv[1]) : 65536;
    std::vector<float> host_input(count);
    double expected_sum = 0.0;
    for (int i = 0; i < count; ++i) {
        host_input[i] = static_cast<float>((i % 31) + 1) * 0.125f;
        expected_sum += static_cast<double>(host_input[i]);
    }

    int threads = 256;
    int blocks = (count + threads * 2 - 1) / (threads * 2);
    if (blocks < 1) {
        blocks = 1;
    }

    float *device_input = nullptr;
    float *device_partials = nullptr;
    check_cuda(cudaMalloc(&device_input, static_cast<size_t>(count) * sizeof(float)), "malloc input");
    check_cuda(cudaMalloc(&device_partials, static_cast<size_t>(blocks) * sizeof(float)), "malloc partials");
    check_cuda(cudaMemcpy(device_input, host_input.data(), static_cast<size_t>(count) * sizeof(float), cudaMemcpyHostToDevice), "copy input");

    size_t shared_bytes = static_cast<size_t>(threads) * sizeof(float);
    parallel_reduction_kernel<<<blocks, threads, shared_bytes>>>(count, device_input, device_partials);
    check_cuda(cudaGetLastError(), "launch parallel_reduction_kernel");
    check_cuda(cudaDeviceSynchronize(), "sync parallel_reduction_kernel");

    std::vector<float> host_partials(blocks);
    check_cuda(cudaMemcpy(host_partials.data(), device_partials, static_cast<size_t>(blocks) * sizeof(float), cudaMemcpyDeviceToHost), "copy partials");

    double gpu_sum = 0.0;
    for (float partial : host_partials) {
        gpu_sum += static_cast<double>(partial);
    }

    cudaFree(device_input);
    cudaFree(device_partials);

    double error = std::fabs(gpu_sum - expected_sum);
    if (error > 1e-2) {
        std::fprintf(stderr, "FAIL expected=%.6f actual=%.6f error=%.6f\n", expected_sum, gpu_sum, error);
        return 1;
    }
    std::printf("PASS count=%d sum=%.6f\n", count, gpu_sum);
    return 0;
}
