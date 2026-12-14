uint halvings(uint n) {
    uint steps = 0u;
    while (n > 1u) {
        n /= 2u;
        steps += 1u;
    }
    return steps;
}

RWStructuredBuffer<uint> results : register(u0);

[numthreads(1, 1, 1)]
void main(uint3 id : SV_DispatchThreadID) {
    results[0] = halvings(16u);
    results[1] = halvings(1u);
}
