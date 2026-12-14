# C++ Hardware

Assembly registers SIMD vectors GPU shaders and bare-metal control.

## Branch prediction and prefetch hints

- Feature slug: `branch-prediction-and-prefetch-hints`
- Support: built in

Guide CPU pipelines and caches using likelihood and memory prefetch annotations.

## Memory mapped hardware registers

- Feature slug: `memory-mapped-hardware-registers`
- Support: built in

Declare bit-exact volatile register overlays for bare-metal peripheral I/O.

## Portable SIMD vector types

- Feature slug: `portable-simd-vector-types`
- Support: built in

Express fixed or scalable data-parallel vector arithmetic independently of CPU ISA.

## Architecture intrinsics

- Feature slug: `architecture-intrinsics`
- Support: library

Invoke target-specific CPU or GPU instructions directly through typed compiler intrinsics.

## Bit manipulation intrinsics

- Feature slug: `bit-manipulation-intrinsics`
- Support: library

Expose hardware popcount leading-zero bit-reverse and rotate operations natively.

## Inline assembly

- Feature slug: `inline-assembly`
- Support: workaround

Embed target instructions with explicit inputs and outputs.
