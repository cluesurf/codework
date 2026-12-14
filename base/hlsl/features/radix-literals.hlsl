RWStructuredBuffer<uint> results : register(u0);

[numthreads(1, 1, 1)]
void main(uint3 id : SV_DispatchThreadID) {
    uint fromBinary = 0b101010u;
    uint fromOctal = 052u;
    uint fromHex = 0x2Au;

    bool allEqual = (fromBinary == 42u) && (fromOctal == 42u) && (fromHex == 42u);
    results[0] = fromBinary;
    results[1] = fromOctal;
    results[2] = fromHex;
    results[3] = allEqual ? 1u : 0u;
}
