// Requires Shader Model 6.2 with -enable-16bit-types for float16_t / 16-bit literals.
RWStructuredBuffer<uint> byteSizes : register(u0);
RWStructuredBuffer<float> sampleOut : register(u1);

[numthreads(1, 1, 1)]
void main(uint3 id : SV_DispatchThreadID) {
    uint small = 255u;
    int64_t wide = 1000LL;
    float ratio = 0.5f;
    float16_t halfRatio = 0.5h;

    byteSizes[0] = sizeof(small);
    byteSizes[1] = sizeof(wide);
    byteSizes[2] = sizeof(ratio);
    byteSizes[3] = sizeof(halfRatio);
    sampleOut[0] = (float)small + (float)wide * ratio + (float)halfRatio;
}
