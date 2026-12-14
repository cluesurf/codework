int sum_positive(int items[5]) {
    int total = 0;
    for (uint i = 0u; i < 5u; ++i) {
        if (items[i] < 0) {
            continue;
        }
        total += items[i];
    }
    return total;
}

RWStructuredBuffer<int> results : register(u0);

[numthreads(1, 1, 1)]
void main(uint3 id : SV_DispatchThreadID) {
    int items[5] = { 3, -1, 4, -2, 5 };
    results[0] = sum_positive(items);
}
