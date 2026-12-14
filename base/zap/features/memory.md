# Zap Memory

Allocation lifetimes ownership borrowing garbage collection and pointers.

## Memory safety without GC

- Feature slug: `memory-safety`
- Support: built in

Guarantee spatial and temporal memory safety statically without tracing collection.

## Per process isolated heaps

- Feature slug: `per-process-isolated-heaps`
- Support: built in

Give each lightweight process its own heap and garbage collector for bounded pauses.

## Arena and bump allocation

- Feature slug: `arena-and-bump-allocation`
- Support: built in

Allocate many temporary objects linearly and reclaim them together in constant time.

## Automatic reference counting

- Feature slug: `automatic-reference-counting`
- Support: built in

Insert retains and releases for object lifetimes.

## Manual deallocation

- Feature slug: `manual-deallocation`
- Support: unsupported

Explicitly release allocated storage.

## Tracing collection

- Feature slug: `tracing-collection`
- Support: unsupported

Reclaim objects unreachable from runtime roots.
