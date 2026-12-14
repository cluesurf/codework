int2 blockScopeDemo() {
    int total = 10;
    int innerTotal = 0;
    {
        int total = 25;
        innerTotal = total;
    }
    return int2(innerTotal, total);
}

RWStructuredBuffer<int2> results : register(u0);

[numthreads(1, 1, 1)]
void main(uint3 id : SV_DispatchThreadID) {
    results[0] = blockScopeDemo();
}
