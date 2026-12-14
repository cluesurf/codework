RWStructuredBuffer<int> results : register(u0);

[numthreads(1, 1, 1)]
void main(uint3 id : SV_DispatchThreadID) {
    int counter = 5;
    int before = counter++;
    int after = ++counter;
    results[0] = before;
    results[1] = after;
    results[2] = counter;
}
