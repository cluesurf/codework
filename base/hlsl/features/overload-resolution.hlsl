// Distinct tags: 1 = int, 2 = float, 3 = pair.
int2 describe(int value) {
    return int2(1, value);
}

int2 describe(float value) {
    return int2(2, (int)value);
}

int2 describe(int first, int second) {
    return int2(3, first + second);
}

RWStructuredBuffer<int2> results : register(u0);

[numthreads(1, 1, 1)]
void main(uint3 id : SV_DispatchThreadID) {
    results[0] = describe(42);
    results[1] = describe(3.5f);
    results[2] = describe(3, 4);
}
