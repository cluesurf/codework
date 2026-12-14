Texture2D<float4> albedoTexture : register(t0);
SamplerState linearSampler : register(s0);

float4 sampleAlbedo(float2 uv) {
    return albedoTexture.Sample(linearSampler, uv);
}

float4 psMain(float2 uv : TEXCOORD0) : SV_Target {
    return sampleAlbedo(float2(0.5f, 0.5f));
}
