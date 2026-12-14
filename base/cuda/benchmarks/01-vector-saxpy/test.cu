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
    float alpha = 2.5f;

    std::vector<float> host_x(count);
    std::vector<float> host_y(count);
    std::vector<float> expected(count);
    for (int i = 0; i < count; ++i) {
        host_x[i] = static_cast<float>((i % 97) - 48) * 0.25f;
        host_y[i] = static_cast<float>((i % 53) - 26) * 0.5f;
        expected[i] = alpha * host_x[i] + host_y[i];
    }

    float *device_x = nullptr;
    float *device_y = nullptr;
    size_t bytes = static_cast<size_t>(count) * sizeof(float);
    check_cuda(cudaMalloc(&device_x, bytes), "cudaMalloc device_x");
    check_cuda(cudaMalloc(&device_y, bytes), "cudaMalloc device_y");
    check_cuda(cudaMemcpy(device_x, host_x.data(), bytes, cudaMemcpyHostToDevice), "copy x");
    check_cuda(cudaMemcpy(device_y, host_y.data(), bytes, cudaMemcpyHostToDevice), "copy y");

    int threads = 256;
    int blocks = (count + threads - 1) / threads;
    vector_saxpy_kernel<<<blocks, threads>>>(count, alpha, device_x, device_y);
    check_cuda(cudaGetLastError(), "launch vector_saxpy_kernel");
    check_cuda(cudaDeviceSynchronize(), "sync vector_saxpy_kernel");
    check_cuda(cudaMemcpy(host_y.data(), device_y, bytes, cudaMemcpyDeviceToHost), "copy result");

    float maximum_error = 0.0f;
    for (int i = 0; i < count; ++i) {
        float delta = std::fabs(host_y[i] - expected[i]);
        if (delta > maximum_error) {
            maximum_error = delta;
        }
    }

    cudaFree(device_x);
    cudaFree(device_y);

    if (maximum_error > 1e-4f) {
        std::fprintf(stderr, "FAIL maximum_error=%.6f\n", maximum_error);
        return 1;
    }
    std::printf("PASS count=%d maximum_error=%.6f\n", count, maximum_error);
    return 0;
}
