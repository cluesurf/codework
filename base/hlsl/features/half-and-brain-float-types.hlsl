// Requires Shader Model 6.2 with -enable-16bit-types.
RWStructuredBuffer<float> values : register(u0);
RWStructuredBuffer<uint> meta : register(u1);

[numthreads(1, 1, 1)]
void main(uint3 id : SV_DispatchThreadID) {
    float16_t a = 1.5h;
    float16_t b = 2.25h;
    float16_t sum = a + b;
    float16_t quantized = (float16_t)1000.5f;

    meta[0] = sizeof(float16_t);
    values[0] = (float)sum;
    values[1] = (float)quantized;
}
