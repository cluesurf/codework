RWStructuredBuffer<float4> results : register(u0);

[numthreads(1, 1, 1)]
void main(uint3 id : SV_DispatchThreadID) {
    float4 a = float4(1.0f, 2.0f, 3.0f, 4.0f);
    float4 b = float4(5.0f, 6.0f, 7.0f, 8.0f);
    results[0] = a + b;
}
