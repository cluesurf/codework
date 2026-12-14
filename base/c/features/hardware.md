# C Hardware

Assembly registers SIMD vectors GPU shaders and bare-metal control.

## Static stack bound analysis

- Feature slug: `static-stack-bound-analysis`
- Support: built in

Compute worst-case call stack depth statically for safety-critical embedded targets.

## Memory mapped hardware registers

- Feature slug: `memory-mapped-hardware-registers`
- Support: built in

Declare bit-exact volatile register overlays for bare-metal peripheral I/O.

## Architecture intrinsics

- Feature slug: `architecture-intrinsics`
- Support: library

Invoke target-specific CPU or GPU instructions directly through typed compiler intrinsics.

## Bit manipulation intrinsics

- Feature slug: `bit-manipulation-intrinsics`
- Support: library

Expose hardware popcount leading-zero bit-reverse and rotate operations natively.

## Branch prediction and prefetch hints

- Feature slug: `branch-prediction-and-prefetch-hints`
- Support: workaround

Guide CPU pipelines and caches using likelihood and memory prefetch annotations.

## Inline assembly

- Feature slug: `inline-assembly`
- Support: workaround

Embed target instructions with explicit inputs and outputs.

## Interrupt handler conventions

- Feature slug: `interrupt-handler-conventions`
- Support: workaround

Emit hardware-safe register preservation and return instructions for CPU interrupts.

## Linker section placement

- Feature slug: `linker-section-placement`
- Support: workaround

Assign functions or static data to explicit binary sections for firmware and kernels.
