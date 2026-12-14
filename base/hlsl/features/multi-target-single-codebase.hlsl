// Same HLSL source compiles to Direct3D 12 DXIL and Vulkan SPIR-V via DXC:
// dxc -T cs_6_0 -E main multi-target-single-codebase.hlsl -Fo greet.dxil
// dxc -spirv -T cs_6_0 -E main multi-target-single-codebase.hlsl -Fo greet.spv
[[vk::binding(0, 0)]] RWStructuredBuffer<uint> output : register(u0, space0);

uint greetChecksum(uint nameHash) {
    return 0x48656C6Cu ^ nameHash;
}

[numthreads(1, 1, 1)]
void main(uint3 id : SV_DispatchThreadID) {
    output[0] = greetChecksum(0x416461u);
}
