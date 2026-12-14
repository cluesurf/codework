// Constant buffer packoffset aligns slots to 16-byte register boundaries (c4 = 64 bytes).
cbuffer AlignedCounters : register(b0) {
    uint64_t firstCounter : packoffset(c0);
    uint64_t secondCounter : packoffset(c4);
};

struct CacheLineCounter {
    uint64_t count;
    uint64_t padding[7];
};

RWStructuredBuffer<CacheLineCounter> counters : register(u0);
RWStructuredBuffer<uint> strideOut : register(u1);

[numthreads(1, 1, 1)]
void main(uint3 id : SV_DispatchThreadID) {
    counters[0].count = firstCounter + secondCounter;
    strideOut[0] = sizeof(CacheLineCounter);
}
