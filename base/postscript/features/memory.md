# PostScript Memory

Allocation lifetimes ownership borrowing garbage collection and pointers.

## Arena and bump allocation

- Feature slug: `arena-and-bump-allocation`
- Support: built in

Allocate many temporary objects linearly and reclaim them together in constant time.

## Tracing collection

- Feature slug: `tracing-collection`
- Support: built in

Reclaim objects unreachable from runtime roots.

## Manual deallocation

- Feature slug: `manual-deallocation`
- Support: workaround

Explicitly release allocated storage.

## Memory safety without GC

- Feature slug: `memory-safety`
- Support: unsupported

Guarantee spatial and temporal memory safety statically without tracing collection.
