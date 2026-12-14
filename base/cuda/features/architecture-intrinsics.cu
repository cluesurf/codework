#include <cuda_runtime.h>
#include <cstdio>

__device__ float4 addFourF32(float4 a, float4 b) {
    return make_float4(
        __fadd_rn(a.x, b.x),
        __fadd_rn(a.y, b.y),
        __fadd_rn(a.z, b.z),
        __fadd_rn(a.w, b.w)
    );
}

__global__ void runVectorAdd(float4 a, float4 b, float4* out) {
    *out = addFourF32(a, b);
}

int main() {
    float4* out = nullptr;
    cudaMallocManaged(&out, sizeof(float4));
    runVectorAdd<<<1, 1>>>(make_float4(1.0f, 2.0f, 3.0f, 4.0f), make_float4(10.0f, 20.0f, 30.0f, 40.0f), out);
    cudaDeviceSynchronize();
    std::printf("[%.1f, %.1f, %.1f, %.1f]\n", out->x, out->y, out->z, out->w);
    cudaFree(out);
}
