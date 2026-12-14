int3 inspectPrimes() {
    static const int primes[5] = { 2, 3, 5, 7, 11 };
    return int3(5, primes[0], primes[4]);
}

RWStructuredBuffer<int3> results : register(u0);

[numthreads(1, 1, 1)]
void main(uint3 id : SV_DispatchThreadID) {
    results[0] = inspectPrimes();
}
