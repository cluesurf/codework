int sumNonZero(int items[4]) {
    int total = 0;
    for (uint i = 0u; i < 4u; ++i) {
        if (items[i] == 0) {
            ;
        } else {
            total += items[i];
        }
    }
    return total;
}

RWStructuredBuffer<int> results : register(u0);

[numthreads(1, 1, 1)]
void main(uint3 id : SV_DispatchThreadID) {
    int first[4] = { 0, 4, 0, 6 };
    int second[4] = { 0, 0, 0, 0 };
    results[0] = sumNonZero(first);
    results[1] = sumNonZero(second);
}
