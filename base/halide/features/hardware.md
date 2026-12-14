# Halide Hardware

Assembly registers SIMD vectors GPU shaders and bare-metal control.

## Block shared memory

- Feature slug: `block-shared-memory`
- Support: built in

Declare storage shared among threads within a block.

## Kernel launches

- Feature slug: `kernel-launches`
- Support: built in

Invoke parallel device code with a grid and block shape.

## Portable SIMD vector types

- Feature slug: `portable-simd-vector-types`
- Support: built in

Express fixed or scalable data-parallel vector arithmetic independently of CPU ISA.
