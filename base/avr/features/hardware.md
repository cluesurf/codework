# AVR Hardware

Assembly registers SIMD vectors GPU shaders and bare-metal control.

## Multiple linear memories

- Feature slug: `multiple-linear-memories`
- Support: built in

Address distinct byte storage spaces by memory index.

## Predicated execution

- Feature slug: `predicated-execution`
- Support: built in

Execute or suppress machine instructions based on condition flags without branching.

## Bit manipulation intrinsics

- Feature slug: `bit-manipulation-intrinsics`
- Support: built in

Expose hardware popcount leading-zero bit-reverse and rotate operations natively.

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
