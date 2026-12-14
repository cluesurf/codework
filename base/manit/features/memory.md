# ManiT Memory

Allocation lifetimes ownership borrowing garbage collection and pointers.

## Manual deallocation

- Feature slug: `manual-deallocation`
- Support: built in

Explicitly release allocated storage.

## Memory safety without GC

- Feature slug: `memory-safety`
- Support: workaround
- Reference: https://github.com/manishthatte/maniTC#readme

Guarantee spatial and temporal memory safety statically without tracing collection.

## Tracing collection

- Feature slug: `tracing-collection`
- Support: unsupported
- Reference: https://github.com/manishthatte/maniTC#readme

Reclaim objects unreachable from runtime roots.
