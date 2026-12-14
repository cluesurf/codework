# PL/M Hardware

Assembly registers SIMD vectors GPU shaders and bare-metal control.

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
