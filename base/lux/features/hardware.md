# Lux Hardware

Assembly registers SIMD vectors GPU shaders and bare-metal control.

## Modular shader interfaces

- Feature slug: `modular-shader-interfaces`
- Support: built in
- Reference: https://shader-slang.org/

Compose GPU shaders using real modules generics and interfaces instead of preprocessor hacks.

## Uniform and varying values

- Feature slug: `uniform-and-varying-values`
- Support: built in
- Reference: https://ispc.github.io/ispc.html

Distinguish gang shared values from per-instance values.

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
