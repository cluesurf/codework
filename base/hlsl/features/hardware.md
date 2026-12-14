# HLSL Hardware

Assembly registers SIMD vectors GPU shaders and bare-metal control.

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
