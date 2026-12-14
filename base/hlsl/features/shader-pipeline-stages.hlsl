struct VsOut {
    float4 position : SV_Position;
};

VsOut vsMain(float2 pos : POSITION) {
    VsOut output;
    output.position = float4(pos, 0.0f, 1.0f);
    return output;
}

float4 fsMain(VsOut input) : SV_Target {
    return float4(1.0f, 0.5f, 0.0f, 1.0f);
}
