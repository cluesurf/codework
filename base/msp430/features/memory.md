# MSP430 Memory

Allocation lifetimes ownership borrowing garbage collection and pointers.

## Manual deallocation

- Feature slug: `manual-deallocation`
- Support: built in

Explicitly release allocated storage.

## Memory safety without GC

- Feature slug: `memory-safety`
- Support: unsupported
- Reference: https://www.ti.com/lit/ug/slau144k/slau144k.pdf

Guarantee spatial and temporal memory safety statically without tracing collection.
