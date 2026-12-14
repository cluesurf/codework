// Compile with explicit entry point: dxc -T cs_6_0 -E main designated-entry-point.hlsl -Fo out.dxil
RWStructuredBuffer<uint> messageOut : register(u0);
RWStructuredBuffer<uint> exitStatus : register(u1);

[numthreads(1, 1, 1)]
void main(uint3 id : SV_DispatchThreadID) {
    uint ready[5] = { 114u, 101u, 97u, 100u, 121u }; // "ready"
    for (uint i = 0u; i < 5u; ++i) {
        messageOut[i] = ready[i];
    }
    exitStatus[0] = 0u;
}
