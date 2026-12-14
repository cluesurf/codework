uint getIndex(inout uint callCounter) {
    callCounter += 1u;
    return 1u;
}

void bumpSlot(inout int counts[2], inout uint callCounter) {
    counts[getIndex(callCounter)] += 5;
}

RWStructuredBuffer<int> results : register(u0);

[numthreads(1, 1, 1)]
void main(uint3 id : SV_DispatchThreadID) {
    int counts[2] = { 10, 20 };
    uint callCounter = 0u;
    bumpSlot(counts, callCounter);
    results[0] = counts[0];
    results[1] = counts[1];
    results[2] = (int)callCounter;
}
