// HLSL 2021 (-HV 2021) function templates.
template<typename T>
T firstOrDefault(T items[2], uint count, T fallback) {
    if (count > 0u) {
        return items[0];
    }
    return fallback;
}

RWStructuredBuffer<int> intOut : register(u0);
RWStructuredBuffer<float> floatOut : register(u1);

[numthreads(1, 1, 1)]
void main(uint3 id : SV_DispatchThreadID) {
    int ints[2] = { 10, 20 };
    float floats[2] = { 0.0f, 0.0f };
    intOut[0] = firstOrDefault<int>(ints, 2u, 0);
    floatOut[0] = firstOrDefault<float>(floats, 0u, -1.0f);
}
