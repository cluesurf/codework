// Uniform values live in constant buffers; varying values differ per invocation.
cbuffer ScaleUniforms : register(b0) {
    float scale;
    uint count;
};

StructuredBuffer<float> offsets : register(t0);
RWStructuredBuffer<float> scaled : register(u0);

[numthreads(4, 1, 1)]
void scaleOffsets(uint3 dispatchId : SV_DispatchThreadID) {
    uint lane = dispatchId.x;
    if (lane < count) {
        float varyingOffset = offsets[lane];
        scaled[lane] = scale * varyingOffset;
    }
}
