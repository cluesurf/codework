RWStructuredBuffer<uint> results : register(u0);

[numthreads(1, 1, 1)]
void main(uint3 id : SV_DispatchThreadID) {
    bool isReady = true;
    bool hasError = false;

    bool canRun = isReady && !hasError;
    bool failed = !isReady || hasError;
    bool compare = false || (3 > 5);

    results[0] = canRun ? 1u : 0u;
    results[1] = failed ? 1u : 0u;
    results[2] = compare ? 1u : 0u;
}
