// Single WGSL source compiles to SPIR-V (Vulkan), MSL (Metal), and HLSL (D3D12).
@group(0) @binding(0) var<storage, read_write> result: array<u32>;

@compute @workgroup_size(1)
fn greet(@builtin(global_invocation_id) gid: vec3<u32>) {
    result[gid.x] = 0x4869u;
}
