// Multiply an integer input by two.
int doubleValue(int n) {
    return 2 * n; // scales n by a factor of two
}

RWStructuredBuffer<int> results : register(u0);

[numthreads(1, 1, 1)]
void main(uint3 id : SV_DispatchThreadID) {
    results[0] = doubleValue(6);
    results[1] = doubleValue(-3);
}
