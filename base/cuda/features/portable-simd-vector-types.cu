#include <cuda_runtime.h>
#include <cstdio>

__host__ __device__ float4 addFloat4(float4 left, float4 right) {
    return make_float4(
        left.x + right.x,
        left.y + right.y,
        left.z + right.z,
        left.w + right.w
    );
}

int main() {
    float4 first = make_float4(1.0f, 2.0f, 3.0f, 4.0f);
    float4 second = make_float4(5.0f, 6.0f, 7.0f, 8.0f);
    float4 sum = addFloat4(first, second);
    std::printf("[%.0f, %.0f, %.0f, %.0f]\n", sum.x, sum.y, sum.z, sum.w);
}
