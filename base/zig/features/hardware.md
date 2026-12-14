# Zig Hardware

Assembly registers SIMD vectors GPU shaders and bare-metal control.

## Architecture intrinsics

- Feature slug: `architecture-intrinsics`
- Support: built in

Invoke target-specific CPU or GPU instructions directly through typed compiler intrinsics.

## Bit manipulation intrinsics

- Feature slug: `bit-manipulation-intrinsics`
- Support: built in

Expose hardware popcount leading-zero bit-reverse and rotate operations natively.

## Branch prediction and prefetch hints

- Feature slug: `branch-prediction-and-prefetch-hints`
- Support: built in

Guide CPU pipelines and caches using likelihood and memory prefetch annotations.

## Endianness aware types

- Feature slug: `endianness-aware-types`
- Support: built in

Specify big-endian or little-endian byte ordering directly on integer or struct layouts.

## Inline assembly

- Feature slug: `inline-assembly`
- Support: built in

Embed target instructions with explicit inputs and outputs.

## Interrupt handler conventions

- Feature slug: `interrupt-handler-conventions`
- Support: built in

Emit hardware-safe register preservation and return instructions for CPU interrupts.

## Linker section placement

- Feature slug: `linker-section-placement`
- Support: built in

Assign functions or static data to explicit binary sections for firmware and kernels.

## Memory mapped hardware registers

- Feature slug: `memory-mapped-hardware-registers`
- Support: built in

Declare bit-exact volatile register overlays for bare-metal peripheral I/O.

## Portable SIMD vector types

- Feature slug: `portable-simd-vector-types`
- Support: built in

Express fixed or scalable data-parallel vector arithmetic independently of CPU ISA.

## Vector swizzles

- Feature slug: `vector-swizzles`
- Support: built in

Select or reorder vector components using field syntax.
