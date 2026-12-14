#define MAX_VALUE(a, b) (((a) > (b)) ? (a) : (b))

RWStructuredBuffer<int> results : register(u0);

[numthreads(1, 1, 1)]
void main(uint3 id : SV_DispatchThreadID) {
    results[0] = MAX_VALUE(10, 25);
    results[1] = MAX_VALUE(3 + 4, 6);
}
