# Zen C Memory

Allocation lifetimes ownership borrowing garbage collection and pointers.

## Deterministic destruction

- Feature slug: `deterministic-destruction`
- Support: built in

Run destruction logic when an owned value leaves its lifetime.

## Manual deallocation

- Feature slug: `manual-deallocation`
- Support: built in

Explicitly release allocated storage.

## Pointer arithmetic

- Feature slug: `pointer-arithmetic`
- Support: built in

Advance a pointer by a number of elements.

## Raw pointers

- Feature slug: `raw-pointers`
- Support: built in

Expose address based access without ordinary reference checks.

## Arena and bump allocation

- Feature slug: `arena-and-bump-allocation`
- Support: library

Allocate many temporary objects linearly and reclaim them together in constant time.

## Memory safety without GC

- Feature slug: `memory-safety`
- Support: unsupported

Guarantee spatial and temporal memory safety statically without tracing collection.

## Tracing collection

- Feature slug: `tracing-collection`
- Support: unsupported

Reclaim objects unreachable from runtime roots.
