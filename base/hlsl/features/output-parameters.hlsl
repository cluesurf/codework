bool tryParsePort(uint digits[4], out uint port) {
    uint value = 0u;
    for (uint i = 0u; i < 4u; ++i) {
        if (digits[i] < 48u || digits[i] > 57u) {
            port = 0u;
            return false;
        }
        value = value * 10u + (digits[i] - 48u);
    }
    port = value;
    return true;
}

RWStructuredBuffer<uint> results : register(u0);

[numthreads(1, 1, 1)]
void main(uint3 id : SV_DispatchThreadID) {
    uint good[4] = { 56u, 48u, 56u, 48u }; // "8080"
    uint bad[4] = { 97u, 98u, 99u, 0u };   // "abc"
    uint portA;
    uint portB;
    results[0] = tryParsePort(good, portA) ? portA : 0u;
    results[1] = tryParsePort(bad, portB) ? portB : 0u;
}
