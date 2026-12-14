// Compile ahead of time via DXC to native DXIL shader bytecode with no interpreter:
// dxc -T cs_6_0 -E main native-compilation.hlsl -Fo hello.dxil
RWStructuredBuffer<uint> messageOut : register(u0);

[numthreads(1, 1, 1)]
void main(uint3 id : SV_DispatchThreadID) {
    uint greeting[11] = { 72u, 101u, 108u, 108u, 111u, 44u, 32u, 65u, 100u, 97u, 33u }; // "Hello, Ada!"
    for (uint i = 0u; i < 11u; ++i) {
        messageOut[i] = greeting[i];
    }
}
