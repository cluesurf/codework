// Unsigned HLSL integer arithmetic wraps modulo 2^N without trapping.
uint wrappingAddU8(uint a, uint b) {
    return (a + b) & 0xFFu;
}

uint wrappingSubU8(uint a, uint b) {
    return (a - b) & 0xFFu;
}

RWStructuredBuffer<uint> results : register(u0);

[numthreads(1, 1, 1)]
void main(uint3 id : SV_DispatchThreadID) {
    results[0] = wrappingAddU8(250u, 10u);
    results[1] = wrappingSubU8(2u, 5u);
    results[2] = 0xFFFFFFFAu + 10u;
}
