float4 addFourF32(float4 a, float4 b) {
    return mad(a, float4(1.0f, 1.0f, 1.0f, 1.0f), b);
}

RWStructuredBuffer<float4> results : register(u0);

[numthreads(1, 1, 1)]
void main(uint3 id : SV_DispatchThreadID) {
    float4 lhs = float4(1.0f, 2.0f, 3.0f, 4.0f);
    float4 rhs = float4(10.0f, 20.0f, 30.0f, 40.0f);
    results[0] = addFourF32(lhs, rhs);
}
