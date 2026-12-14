uint3 inspectBits(uint value) {
    uint popcount = countbits(value);
    uint leadingZeros = (value == 0u) ? 32u : (31u - firstbithigh(value));
    uint rotateLeft4 = (value << 4u) | (value >> 28u);
    return uint3(popcount, leadingZeros, rotateLeft4);
}

RWStructuredBuffer<uint3> results : register(u0);

[numthreads(1, 1, 1)]
void main(uint3 id : SV_DispatchThreadID) {
    results[0] = inspectBits(0x000000F5u);
}
