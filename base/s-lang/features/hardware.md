# S-Lang Hardware

Assembly registers SIMD vectors GPU shaders and bare-metal control.

## Modular shader interfaces

- Feature slug: `modular-shader-interfaces`
- Support: built in
- Reference: https://shader-slang.org/

Compose GPU shaders using real modules generics and interfaces instead of preprocessor hacks.

## Subgroup and warp shuffles

- Feature slug: `subgroup-and-warp-shuffles`
- Support: built in

Exchange register values directly across GPU threads in one warp without shared memory.

## Explicit GPU pipeline layouts

- Feature slug: `explicit-gpu-pipeline-layouts`
- Support: built in
- Reference: https://www.w3.org/TR/WGSL/

Bind descriptor groups storage buffers and pipeline locations explicitly in shader syntax.

## Ray tracing intrinsics

- Feature slug: `ray-tracing-intrinsics`
- Support: built in

Traverse hardware bounding volume hierarchies and invoke hit shaders natively.

## Shader pipeline stages

- Feature slug: `shader-pipeline-stages`
- Support: built in

Declare vertex fragment compute mesh or ray-generation entry points in shader code.

## Texture and sampler builtins

- Feature slug: `texture-and-sampler-builtins`
- Support: built in

Sample filtered mipmapped images directly through dedicated shader hardware types.
