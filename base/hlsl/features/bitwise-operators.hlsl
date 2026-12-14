RWStructuredBuffer<uint> results : register(u0);

[numthreads(1, 1, 1)]
void main(uint3 id : SV_DispatchThreadID) {
    uint maskA = 0b1100u;
    uint maskB = 0b1010u;

    results[0] = maskA & maskB;
    results[1] = maskA | maskB;
    results[2] = maskA ^ maskB;
    results[3] = (~maskA) & 0xFu;
}
