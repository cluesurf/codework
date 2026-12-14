# Lux

Lux is a math-first GPU shader language by rudybear that compiles declarative `surface`, `geometry`, `lighting`, `splat`, and `pipeline` blocks to SPIR-V for Vulkan and Metal and transpiles to WGSL for WebGPU.

## Implementation notes

- Upstream public repository: [rudybear/lux](https://github.com/rudybear/lux).
- Compiler (`luxc`) is built in Python with Lark, includes mem2reg/CSE/inlining passes, forward-mode `@differentiable` automatic differentiation, OpenPBR Surface v1.1, Gaussian splatting, and a CPU shader debugger (`--debug-run`).
- Licensed under MIT.

## Trade-offs

- Removes GLSL binding and layout boilerplate while generating multi-stage raster, ray-tracing, and mesh-shader pipelines from shared material math.
- Specialized strictly for GPU shaders with explicit type annotations and no general-purpose host execution.
