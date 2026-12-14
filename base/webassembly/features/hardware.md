# WebAssembly Hardware

Assembly registers SIMD vectors GPU shaders and bare-metal control.

## Multiple linear memories

- Feature slug: `multiple-linear-memories`
- Support: built in

Address distinct byte storage spaces by memory index.

## Structured branch depths

- Feature slug: `structured-branch-depths`
- Support: built in
- Reference: https://webassembly.github.io/exception-handling/core/syntax/instructions.html

Target an enclosing control construct by relative nesting depth.

## Bit manipulation intrinsics

- Feature slug: `bit-manipulation-intrinsics`
- Support: built in

Expose hardware popcount leading-zero bit-reverse and rotate operations natively.

## Portable SIMD vector types

- Feature slug: `portable-simd-vector-types`
- Support: built in

Express fixed or scalable data-parallel vector arithmetic independently of CPU ISA.
