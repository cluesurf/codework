# Mojo Hardware

Assembly registers SIMD vectors GPU shaders and bare-metal control.

## Address space qualifiers

- Feature slug: `address-space-qualifiers`
- Support: built in

Annotate pointers and variables with global shared uniform or local memory spaces.

## Architecture intrinsics

- Feature slug: `architecture-intrinsics`
- Support: built in

Invoke target-specific CPU or GPU instructions directly through typed compiler intrinsics.

## Inline assembly

- Feature slug: `inline-assembly`
- Support: built in

Embed target instructions with explicit inputs and outputs.

## Portable SIMD vector types

- Feature slug: `portable-simd-vector-types`
- Support: built in

Express fixed or scalable data-parallel vector arithmetic independently of CPU ISA.

## Subgroup and warp shuffles

- Feature slug: `subgroup-and-warp-shuffles`
- Support: library

Exchange register values directly across GPU threads in one warp without shared memory.

## Bit manipulation intrinsics

- Feature slug: `bit-manipulation-intrinsics`
- Support: library

Expose hardware popcount leading-zero bit-reverse and rotate operations natively.

## Block shared memory

- Feature slug: `block-shared-memory`
- Support: library

Declare storage shared among threads within a block.

## Kernel launches

- Feature slug: `kernel-launches`
- Support: library

Invoke parallel device code with a grid and block shape.

## Workgroup barriers

- Feature slug: `workgroup-barriers`
- Support: library

Synchronize cooperating invocations at a program point.
