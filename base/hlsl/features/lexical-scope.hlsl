static const int base = 10;

int addBase(int x) {
    return x + base;
}

int callWithLocalBase() {
    int base = 100;
    return addBase(5);
}

RWStructuredBuffer<int> results : register(u0);

[numthreads(1, 1, 1)]
void main(uint3 id : SV_DispatchThreadID) {
    results[0] = callWithLocalBase();
}
