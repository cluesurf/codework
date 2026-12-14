# Nax Memory

Allocation lifetimes ownership borrowing garbage collection and pointers.

## Arena and bump allocation

- Feature slug: `arena-and-bump-allocation`
- Support: built in

Allocate many temporary objects linearly and reclaim them together in constant time.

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

## Tracing collection

- Feature slug: `tracing-collection`
- Support: built in

Reclaim objects unreachable from runtime roots.

## Unsafe blocks

- Feature slug: `unsafe-blocks`
- Support: built in

Mark code allowed to perform operations outside static guarantees.

## Memory safety without GC

- Feature slug: `memory-safety`
- Support: unsupported

Guarantee spatial and temporal memory safety statically without tracing collection.
