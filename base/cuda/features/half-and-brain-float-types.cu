#include <cuda_bf16.h>
#include <cuda_fp16.h>
#include <cuda_runtime.h>
#include <cstdio>

__global__ void halfMathKernel(float* results) {
    __half first = __float2half(1.5f);
    __half second = __float2half(2.25f);
    __half sum = __hadd(first, second);
    __half fp16Quantized = __float2half(1000.5f);
    __nv_bfloat16 bf16Quantized = __float2bfloat16(1000.5f);
    results[0] = __half2float(sum);
    results[1] = __half2float(fp16Quantized);
    results[2] = __bfloat162float(bf16Quantized);
}

int main() {
    static_assert(sizeof(__half) == 2 && sizeof(__nv_bfloat16) == 2);
    float* results = nullptr;
    cudaMallocManaged(&results, 3 * sizeof(float));
    halfMathKernel<<<1, 1>>>(results);
    cudaDeviceSynchronize();
    std::printf("bytes=%zu sum=%.2f fp16=%.1f bf16=%.1f\n", sizeof(__half), results[0], results[1], results[2]);
    cudaFree(results);
}
