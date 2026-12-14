static const int MAX_RETRIES = 3;

int totalAttempts(int extra) {
    return MAX_RETRIES + extra;
}

RWStructuredBuffer<int> results : register(u0);

[numthreads(1, 1, 1)]
void main(uint3 id : SV_DispatchThreadID) {
    results[0] = totalAttempts(2);
}
