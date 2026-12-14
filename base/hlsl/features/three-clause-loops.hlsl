uint sum_powers_below(uint limit) {
    uint total = 0u;
    for (uint x = 1u; x < limit; x *= 2u) {
        total += x;
    }
    return total;
}

RWStructuredBuffer<uint> results : register(u0);

[numthreads(1, 1, 1)]
void main(uint3 id : SV_DispatchThreadID) {
    results[0] = sum_powers_below(100u);
    results[1] = sum_powers_below(10u);
}
