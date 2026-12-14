StructuredBuffer<int> items : register(t0);
RWStructuredBuffer<int> totalOut : register(u0);

cbuffer Params : register(b0) {
    uint itemCount;
};

int sumNonZero(uint count) {
    int total = 0;
    [loop]
    for (uint i = 0u; i < count; ++i) {
        int value = items[i];
        [branch]
        if (value != 0) {
            total += value;
        }
    }
    return total;
}

[numthreads(1, 1, 1)]
void main(uint3 id : SV_DispatchThreadID) {
    totalOut[0] = sumNonZero(itemCount);
}
