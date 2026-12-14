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
    int dimension = (argc > 1) ? std::atoi(argv[1]) : 64;
    size_t element_count = static_cast<size_t>(dimension) * static_cast<size_t>(dimension);
    size_t bytes = element_count * sizeof(float);

    std::vector<float> host_a(element_count);
    std::vector<float> host_b(element_count);
    std::vector<float> host_c(element_count, 0.0f);

    for (int i = 0; i < dimension; ++i) {
        for (int j = 0; j < dimension; ++j) {
            host_a[i * dimension + j] = static_cast<float>((i * 7 + j * 3) % 19 - 9) * 0.125f;
            host_b[i * dimension + j] = static_cast<float>((i * 5 + j * 11) % 17 - 8) * 0.125f;
        }
    }

    float *device_a = nullptr;
    float *device_b = nullptr;
    float *device_c = nullptr;
    check_cuda(cudaMalloc(&device_a, bytes), "malloc a");
    check_cuda(cudaMalloc(&device_b, bytes), "malloc b");
    check_cuda(cudaMalloc(&device_c, bytes), "malloc c");
    check_cuda(cudaMemcpy(device_a, host_a.data(), bytes, cudaMemcpyHostToDevice), "copy a");
    check_cuda(cudaMemcpy(device_b, host_b.data(), bytes, cudaMemcpyHostToDevice), "copy b");

    dim3 block(TILE_DIMENSION, TILE_DIMENSION);
    dim3 grid(
        (dimension + TILE_DIMENSION - 1) / TILE_DIMENSION,
        (dimension + TILE_DIMENSION - 1) / TILE_DIMENSION
    );
    matrix_multiply_tiled_kernel<<<grid, block>>>(dimension, device_a, device_b, device_c);
    check_cuda(cudaGetLastError(), "launch matrix_multiply_tiled_kernel");
    check_cuda(cudaDeviceSynchronize(), "sync matrix_multiply_tiled_kernel");
    check_cuda(cudaMemcpy(host_c.data(), device_c, bytes, cudaMemcpyDeviceToHost), "copy c");

    float maximum_error = 0.0f;
    for (int i = 0; i < dimension; ++i) {
        for (int j = 0; j < dimension; ++j) {
            float reference = 0.0f;
            for (int k = 0; k < dimension; ++k) {
                reference += host_a[i * dimension + k] * host_b[k * dimension + j];
            }
            float delta = std::fabs(host_c[i * dimension + j] - reference);
            if (delta > maximum_error) {
                maximum_error = delta;
            }
        }
    }

    cudaFree(device_a);
    cudaFree(device_b);
    cudaFree(device_c);

    if (maximum_error > 1e-3f) {
        std::fprintf(stderr, "FAIL maximum_error=%.6f\n", maximum_error);
        return 1;
    }
    std::printf("PASS dimension=%d maximum_error=%.6f\n", dimension, maximum_error);
    return 0;
}
