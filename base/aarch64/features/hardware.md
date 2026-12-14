# AArch64 Hardware

Assembly registers SIMD vectors GPU shaders and bare-metal control.

## Predicated execution

- Feature slug: `predicated-execution`
- Support: built in

Execute or suppress machine instructions based on condition flags without branching.

## Scalable vector lane masks

- Feature slug: `scalable-vector-lane-masks`
- Support: built in

Mask individual SIMD lanes dynamically for hardware-agnostic vector widths.

## Bit manipulation intrinsics

- Feature slug: `bit-manipulation-intrinsics`
- Support: built in

Expose hardware popcount leading-zero bit-reverse and rotate operations natively.

## Explicit register operands

- Feature slug: `explicit-register-operands`
- Support: built in

Address named CPU registers directly in instruction syntax.
