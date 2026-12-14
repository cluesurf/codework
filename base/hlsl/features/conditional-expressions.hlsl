// Tier encoding: 2 = hot, 1 = mild, 0 = cold.
uint classify(int temp) {
    const uint tier = (temp >= 30) ? 2u : ((temp >= 15) ? 1u : 0u);
    return tier;
}

RWStructuredBuffer<uint> results : register(u0);

[numthreads(1, 1, 1)]
void main(uint3 id : SV_DispatchThreadID) {
    results[0] = classify(32);
    results[1] = classify(20);
    results[2] = classify(5);
}
