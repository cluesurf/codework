# HLSL

HLSL (High-Level Shading Language, Shader Model 6.0) is Microsoft's shader and compute language compiling via DXC to DXIL for Direct3D 12 and to SPIR-V for Vulkan. Compute shaders declare `[numthreads(x, y, z)]`, semantic parameters such as `SV_DispatchThreadID`, structured buffers, and `groupshared` arrays.

## Implementation notes

- Each `code.hlsl` contains a pure compute shader entry point (`main`) targeting `cs_6_0` with explicit register slots (`b0`, `t0..t1`, `u0`).
- Each `test.hlsl` provides a companion compute verification shader checking analytical outputs and tallying mismatches via `InterlockedAdd`.
- `02-parallel-reduction` and `03-matrix-multiply-tiled` synchronize `groupshared` buffers with `GroupMemoryBarrierWithGroupSync()`.

## Trade-offs

- Mature DXC optimization and dual DXIL/SPIR-V output support modern graphics and compute pipelines, while explicit register-space annotations and Direct3D binding conventions add friction for non-graphics compute code.
