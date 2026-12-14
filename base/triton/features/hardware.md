# Triton Hardware

Assembly registers SIMD vectors GPU shaders and bare-metal control.

## Predicated execution

- Feature slug: `predicated-execution`
- Support: built in

Execute or suppress machine instructions based on condition flags without branching.

## Architecture intrinsics

- Feature slug: `architecture-intrinsics`
- Support: built in

Invoke target-specific CPU or GPU instructions directly through typed compiler intrinsics.

## Inline assembly

- Feature slug: `inline-assembly`
- Support: built in

Embed target instructions with explicit inputs and outputs.

## Kernel launches

- Feature slug: `kernel-launches`
- Support: built in

Invoke parallel device code with a grid and block shape.

## Portable SIMD vector types

- Feature slug: `portable-simd-vector-types`
- Support: built in

Express fixed or scalable data-parallel vector arithmetic independently of CPU ISA.

## Workgroup barriers

- Feature slug: `workgroup-barriers`
- Support: built in

Synchronize cooperating invocations at a program point.

## Block shared memory

- Feature slug: `block-shared-memory`
- Support: workaround

Declare storage shared among threads within a block.
