// HLSL 2021 (-HV 2021) short-circuits scalar && and || operands.
bool safeDivides(int divisor, int dividend) {
    return (divisor != 0) && ((dividend % divisor) == 0);
}

bool probeSideEffect(inout uint probeCount) {
    probeCount += 1u;
    return true;
}

RWStructuredBuffer<uint> results : register(u0);

[numthreads(1, 1, 1)]
void main(uint3 id : SV_DispatchThreadID) {
    uint probeCount = 0u;
    bool dividesZero = safeDivides(0, 10);
    bool skipped = true || probeSideEffect(probeCount);
    results[0] = dividesZero ? 1u : 0u;
    results[1] = skipped ? 1u : 0u;
    results[2] = probeCount;
}
