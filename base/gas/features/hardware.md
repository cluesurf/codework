# GNU Assembler (GAS) Hardware

Assembly registers SIMD vectors GPU shaders and bare-metal control.

## Multiple linear memories

- Feature slug: `multiple-linear-memories`
- Support: built in

Address distinct byte storage spaces by memory index.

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

## Branch prediction and prefetch hints

- Feature slug: `branch-prediction-and-prefetch-hints`
- Support: built in

Guide CPU pipelines and caches using likelihood and memory prefetch annotations.

## Endianness aware types

- Feature slug: `endianness-aware-types`
- Support: built in

Specify big-endian or little-endian byte ordering directly on integer or struct layouts.

## Explicit register operands

- Feature slug: `explicit-register-operands`
- Support: built in

Address named CPU registers directly in instruction syntax.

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
