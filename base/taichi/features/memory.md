# Taichi Memory

Allocation lifetimes ownership borrowing garbage collection and pointers.

## Arena and bump allocation

- Feature slug: `arena-and-bump-allocation`
- Support: built in

Allocate many temporary objects linearly and reclaim them together in constant time.

## Atomic memory ordering

- Feature slug: `atomic-memory-ordering`
- Support: built in

Specify ordering constraints on concurrent atomic operations.

## Memory safety without GC

- Feature slug: `memory-safety`
- Support: workaround

Guarantee spatial and temporal memory safety statically without tracing collection.
