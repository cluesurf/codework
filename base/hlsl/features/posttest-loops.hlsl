uint count_digits(uint n) {
    uint digits = 0u;
    do {
        digits += 1u;
        n /= 10u;
    } while (n > 0u);
    return digits;
}

RWStructuredBuffer<uint> results : register(u0);

[numthreads(1, 1, 1)]
void main(uint3 id : SV_DispatchThreadID) {
    results[0] = count_digits(0u);
    results[1] = count_digits(4096u);
}
