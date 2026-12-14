# GLSL

GLSL (OpenGL Shading Language 4.50/4.60) is a C-like graphics and compute shading language targeting OpenGL and Vulkan via SPIR-V. Compute shaders declare fixed workgroup dimensions, storage buffer bindings (`std430`), workgroup `shared` arrays, and explicit execution barriers.

## Implementation notes

- Every `code.glsl` is a standalone `#version 450` compute shader compiling cleanly to Vulkan SPIR-V with `glslangValidator -V -S comp`.
- Every `test.glsl` is a companion verification compute shader that validates output buffer values against deterministic analytical expectations and counts mismatches with `atomicAdd`.
- `02-parallel-reduction` and `03-matrix-multiply-tiled` coordinate `shared` arrays with `barrier()` between load and compute phases.

## Trade-offs

- Native vector/matrix primitives and broad Vulkan/OpenGL driver support simplify GPU graphics and compute shaders, while the lack of generics, raw pointers in standard profiles, and host-side descriptor setup add ceremony for general compute pipelines.
