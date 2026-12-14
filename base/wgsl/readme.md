# WGSL

WGSL (WebGPU Shading Language) is the W3C shader language for WebGPU, translating portably to Metal Shading Language, SPIR-V, and HLSL. It uses Rust-inspired syntax (`fn`, `let`, `var`, explicit integer widths `u32`/`i32`) and enforces static uniformity analysis and memory-safe bounds semantics.

## Implementation notes

- Each `code.wgsl` is a standalone `@compute` shader validated by `naga` (or Tint) with explicit `@group(0) @binding(n)` storage and uniform buffers.
- Every `workgroupBarrier()` in `02-parallel-reduction` and `03-matrix-multiply-tiled` executes strictly in uniform control flow across all invocations in the workgroup to satisfy WGSL uniformity rules.
- Each `test.wgsl` provides a companion verification compute shader checking output storage buffers against reference expressions and recording failures via `atomicAdd`.

## Trade-offs

- Guaranteed cross-platform portability and elimination of out-of-bounds undefined behavior simplify browser and native GPU deployment, while uniformity constraints and the absence of generics or raw buffer pointers narrow low-level optimization idioms.
