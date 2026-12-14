// HLSL forbids raw pointers and manual heap frees; read-only and read-write views
// enforce disjoint access and hardware-clamped bounds without a garbage collector.
StructuredBuffer<int> readSlice : register(t0);
RWStructuredBuffer<int> ownedValues : register(u0);
RWStructuredBuffer<int> summary : register(u1);

int sumSlice(uint count) {
    int total = 0;
    for (uint i = 0u; i < count; ++i) {
        total += readSlice[i];
    }
    return total;
}

[numthreads(1, 1, 1)]
void main(uint3 id : SV_DispatchThreadID) {
    int total = sumSlice(3u);
    ownedValues[3] = 8;
    summary[0] = total;
    summary[1] = 4;
}
