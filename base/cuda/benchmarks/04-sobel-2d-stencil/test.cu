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

static int host_clamp(int value, int limit) {
    if (value < 0) return 0;
    if (value >= limit) return limit - 1;
    return value;
}

int main(int argc, char **argv) {
    int width = (argc > 1) ? std::atoi(argv[1]) : 128;
    int height = (argc > 2) ? std::atoi(argv[2]) : 128;
    size_t pixel_count = static_cast<size_t>(width) * static_cast<size_t>(height);
    size_t bytes = pixel_count * sizeof(float);

    std::vector<float> host_input(pixel_count);
    std::vector<float> host_output(pixel_count, 0.0f);
    for (int y = 0; y < height; ++y) {
        for (int x = 0; x < width; ++x) {
            host_input[y * width + x] = static_cast<float>((x * 3 + y * 5) % 256);
        }
    }

    float *device_input = nullptr;
    float *device_output = nullptr;
    check_cuda(cudaMalloc(&device_input, bytes), "malloc input");
    check_cuda(cudaMalloc(&device_output, bytes), "malloc output");
    check_cuda(cudaMemcpy(device_input, host_input.data(), bytes, cudaMemcpyHostToDevice), "copy input");

    dim3 block(16, 16);
    dim3 grid((width + 15) / 16, (height + 15) / 16);
    sobel_2d_stencil_kernel<<<grid, block>>>(width, height, device_input, device_output);
    check_cuda(cudaGetLastError(), "launch sobel_2d_stencil_kernel");
    check_cuda(cudaDeviceSynchronize(), "sync sobel_2d_stencil_kernel");
    check_cuda(cudaMemcpy(host_output.data(), device_output, bytes, cudaMemcpyDeviceToHost), "copy output");

    float maximum_error = 0.0f;
    for (int y = 0; y < height; ++y) {
        for (int x = 0; x < width; ++x) {
            int xl = host_clamp(x - 1, width);
            int xr = host_clamp(x + 1, width);
            int yt = host_clamp(y - 1, height);
            int yb = host_clamp(y + 1, height);
            float tl = host_input[yt * width + xl];
            float tm = host_input[yt * width + x];
            float tr = host_input[yt * width + xr];
            float ml = host_input[y * width + xl];
            float mr = host_input[y * width + xr];
            float bl = host_input[yb * width + xl];
            float bm = host_input[yb * width + x];
            float br = host_input[yb * width + xr];
            float gx = -tl + tr - 2.0f * ml + 2.0f * mr - bl + br;
            float gy = -tl - 2.0f * tm - tr + bl + 2.0f * bm + br;
            float expected = std::sqrt(gx * gx + gy * gy);
            float delta = std::fabs(host_output[y * width + x] - expected);
            if (delta > maximum_error) {
                maximum_error = delta;
            }
        }
    }

    cudaFree(device_input);
    cudaFree(device_output);

    if (maximum_error > 1e-4f) {
        std::fprintf(stderr, "FAIL maximum_error=%.6f\n", maximum_error);
        return 1;
    }
    std::printf("PASS width=%d height=%d maximum_error=%.6f\n", width, height, maximum_error);
    return 0;
}
