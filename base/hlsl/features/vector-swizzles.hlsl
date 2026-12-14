RWStructuredBuffer<float4> colorOut : register(u0);
RWStructuredBuffer<float3> swappedOut : register(u1);

[numthreads(1, 1, 1)]
void main(uint3 id : SV_DispatchThreadID) {
    float4 color = float4(1.0f, 0.5f, 0.25f, 1.0f);
    float3 swapped = color.bgr;
    color.xy = float2(0.0f, 1.0f);

    swappedOut[0] = swapped;
    colorOut[0] = color;
}
