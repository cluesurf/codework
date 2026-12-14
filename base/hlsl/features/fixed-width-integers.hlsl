// Shader Model 6.2 (-enable-16bit-types) exposes exact 16-, 32-, and 64-bit scalars.
RWStructuredBuffer<uint> sizes : register(u0);
RWStructuredBuffer<int64_t> wideOut : register(u1);

[numthreads(1, 1, 1)]
void main(uint3 id : SV_DispatchThreadID) {
    int16_t small = 127;
    uint16_t port = 65535u;
    int64_t counter = 1000000000000LL;

    sizes[0] = sizeof(small);
    sizes[1] = sizeof(port);
    sizes[2] = sizeof(counter);
    wideOut[0] = counter + (int64_t)small + (int64_t)port;
}
