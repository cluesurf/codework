# Odin Hardware

Assembly registers SIMD vectors GPU shaders and bare-metal control.

## Endianness aware types

- Feature slug: `endianness-aware-types`
- Support: built in

Specify big-endian or little-endian byte ordering directly on integer or struct layouts.

## Portable SIMD vector types

- Feature slug: `portable-simd-vector-types`
- Support: built in

Express fixed or scalable data-parallel vector arithmetic independently of CPU ISA.

## Vector swizzles

- Feature slug: `vector-swizzles`
- Support: built in

Select or reorder vector components using field syntax.

## Architecture intrinsics

- Feature slug: `architecture-intrinsics`
- Support: library

Invoke target-specific CPU or GPU instructions directly through typed compiler intrinsics.

## Bit manipulation intrinsics

- Feature slug: `bit-manipulation-intrinsics`
- Support: library

Expose hardware popcount leading-zero bit-reverse and rotate operations natively.

## Branch prediction and prefetch hints

- Feature slug: `branch-prediction-and-prefetch-hints`
- Support: library

Guide CPU pipelines and caches using likelihood and memory prefetch annotations.
