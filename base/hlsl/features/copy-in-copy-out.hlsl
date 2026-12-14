// HLSL inout parameters use strict copy-in, copy-out semantics.
void clampAndDouble(inout int value) {
    if (value > 10) {
        value = 10;
    }
    value = value * 2;
}

RWStructuredBuffer<int> scores : register(u0);

[numthreads(1, 1, 1)]
void main(uint3 id : SV_DispatchThreadID) {
    int first = 6;
    int second = 15;
    clampAndDouble(first);
    clampAndDouble(second);
    scores[0] = first;
    scores[1] = second;
}
