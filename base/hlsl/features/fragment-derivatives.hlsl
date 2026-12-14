float2 computeGradient(float2 uv) {
    float dx = ddx(uv.x);
    float dy = ddy(uv.y);
    return float2(abs(dx), abs(dy));
}

float4 psMain(float2 uv : TEXCOORD0) : SV_Target {
    float2 grad = computeGradient(uv);
    return float4(grad, 0.0f, 1.0f);
}
