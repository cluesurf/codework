uint countLongWords(uint wordLengths[4]) {
    uint count = 0u;
    uint len = 0u;
    for (uint i = 0u; i < 4u; ++i) {
        if ((len = wordLengths[i]) > 3u) {
            count += (len > 0u) ? 1u : 0u;
        }
    }
    return count;
}

RWStructuredBuffer<uint> results : register(u0);

[numthreads(1, 1, 1)]
void main(uint3 id : SV_DispatchThreadID) {
    uint mixed[4] = { 3u, 5u, 3u, 6u };
    uint shortOnly[4] = { 1u, 2u, 2u, 0u };
    results[0] = countLongWords(mixed);
    results[1] = countLongWords(shortOnly);
}
