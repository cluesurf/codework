# HLSL Hardware

Assembly registers SIMD vectors GPU shaders and bare-metal control.

## Fragment derivatives

- Feature slug: `fragment-derivatives`
- Support: built in

Estimate local variation using nearby fragment evaluations.

## Subgroup and warp shuffles

- Feature slug: `subgroup-and-warp-shuffles`
- Support: built in

Exchange register values directly across GPU threads in one warp without shared memory.

## Uniform and varying values

- Feature slug: `uniform-and-varying-values`
- Support: built in
- Reference: https://ispc.github.io/ispc.html

Distinguish gang shared values from per-instance values.

## Address space qualifiers

- Feature slug: `address-space-qualifiers`
- Support: built in

Annotate pointers and variables with global shared uniform or local memory spaces.

## Architecture intrinsics

- Feature slug: `architecture-intrinsics`
- Support: built in

Invoke target-specific CPU or GPU instructions directly through typed compiler intrinsics.

## Bit manipulation intrinsics

- Feature slug: `bit-manipulation-intrinsics`
- Support: built in

Expose hardware popcount leading-zero bit-reverse and rotate operations natively.

## Block shared memory

- Feature slug: `block-shared-memory`
- Support: built in

Declare storage shared among threads within a block.

## Branch prediction and prefetch hints

- Feature slug: `branch-prediction-and-prefetch-hints`
- Support: built in

Guide CPU pipelines and caches using likelihood and memory prefetch annotations.

## Explicit GPU pipeline layouts

- Feature slug: `explicit-gpu-pipeline-layouts`
- Support: built in
- Reference: https://www.w3.org/TR/WGSL/

Bind descriptor groups storage buffers and pipeline locations explicitly in shader syntax.

## Portable SIMD vector types

- Feature slug: `portable-simd-vector-types`
- Support: built in

Express fixed or scalable data-parallel vector arithmetic independently of CPU ISA.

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

## Vector swizzles

- Feature slug: `vector-swizzles`
- Support: built in

Select or reorder vector components using field syntax.

## Workgroup barriers

- Feature slug: `workgroup-barriers`
- Support: built in

Synchronize cooperating invocations at a program point.
