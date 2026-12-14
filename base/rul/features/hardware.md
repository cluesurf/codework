# Rul Hardware

Assembly registers SIMD vectors GPU shaders and bare-metal control.

## Predicated execution

- Feature slug: `predicated-execution`
- Support: built in

Execute or suppress machine instructions based on condition flags without branching.

## Scalable vector lane masks

- Feature slug: `scalable-vector-lane-masks`
- Support: built in

Mask individual SIMD lanes dynamically for hardware-agnostic vector widths.

## Portable SIMD vector types

- Feature slug: `portable-simd-vector-types`
- Support: built in

Express fixed or scalable data-parallel vector arithmetic independently of CPU ISA.
