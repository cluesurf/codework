#define DECLARE_COUNTER(name) int counter_##name = 0

RWStructuredBuffer<int> results : register(u0);

[numthreads(1, 1, 1)]
void main(uint3 id : SV_DispatchThreadID) {
    DECLARE_COUNTER(hits);
    counter_hits += 1;
    results[0] = counter_hits;
}
