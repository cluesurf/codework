# Ada Hardware

Assembly registers SIMD vectors GPU shaders and bare-metal control.

## Static stack bound analysis

- Feature slug: `static-stack-bound-analysis`
- Support: built in

Compute worst-case call stack depth statically for safety-critical embedded targets.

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
