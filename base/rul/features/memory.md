# Rul Memory

Allocation lifetimes ownership borrowing garbage collection and pointers.

## Memory safety without GC

- Feature slug: `memory-safety`
- Support: built in

Guarantee spatial and temporal memory safety statically without tracing collection.

## Region types

- Feature slug: `region-types`
- Support: built in

Track groups of allocations with a shared lifetime.

## Arena and bump allocation

- Feature slug: `arena-and-bump-allocation`
- Support: built in

Allocate many temporary objects linearly and reclaim them together in constant time.

## Shared borrowing

- Feature slug: `shared-borrowing`
- Support: built in

Lend read access while preventing conflicting writes.

## Automatic reference counting

- Feature slug: `automatic-reference-counting`
- Support: unsupported

Insert retains and releases for object lifetimes.

## Manual deallocation

- Feature slug: `manual-deallocation`
- Support: unsupported

Explicitly release allocated storage.

## Raw pointers

- Feature slug: `raw-pointers`
- Support: unsupported

Expose address based access without ordinary reference checks.

## Tracing collection

- Feature slug: `tracing-collection`
- Support: unsupported

Reclaim objects unreachable from runtime roots.
