int parseTwoDigits(uint tensAscii, uint onesAscii) {
    return (int)((tensAscii - 48u) * 10u + (onesAscii - 48u));
}

RWStructuredBuffer<int> results : register(u0);

[numthreads(1, 1, 1)]
void main(uint3 id : SV_DispatchThreadID) {
    uint2 value = uint2(52u, 50u); // ASCII "42"
    int parsed = parseTwoDigits(value.x, value.y);
    {
        int value = parsed;
        int doubled = value * 2;
        {
            int value = doubled;
            results[0] = value;
        }
    }
}
