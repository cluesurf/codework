#include <cuda_runtime.h>
#include <cstdio>

__device__ float4 sampleAlbedo(cudaTextureObject_t albedoTexture, float2 uv) {
    return tex2D<float4>(albedoTexture, uv.x, uv.y);
}

__global__ void sampleCenterKernel(cudaTextureObject_t albedoTexture, float4* out) {
    *out = sampleAlbedo(albedoTexture, make_float2(0.5f, 0.5f));
}

int main() {
    cudaTextureDesc samplerDesc{};
    samplerDesc.addressMode[0] = cudaAddressModeClamp;
    samplerDesc.addressMode[1] = cudaAddressModeClamp;
    samplerDesc.filterMode = cudaFilterModeLinear;
    samplerDesc.readMode = cudaReadModeElementType;
    samplerDesc.normalizedCoords = 1;
    std::printf("linearSampler normalized=%d\n", samplerDesc.normalizedCoords);
}
