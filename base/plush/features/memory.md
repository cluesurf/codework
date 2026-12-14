# Plush Memory

Allocation lifetimes ownership borrowing garbage collection and pointers.

## Per process isolated heaps

- Feature slug: `per-process-isolated-heaps`
- Support: built in

Give each lightweight process its own heap and garbage collector for bounded pauses.

## Tracing collection

- Feature slug: `tracing-collection`
- Support: built in

Reclaim objects unreachable from runtime roots.

## Memory safety without GC

- Feature slug: `memory-safety`
- Support: unsupported

Guarantee spatial and temporal memory safety statically without tracing collection.

## Manual deallocation

- Feature slug: `manual-deallocation`
- Support: unsupported

Explicitly release allocated storage.

## Raw pointers

- Feature slug: `raw-pointers`
- Support: unsupported

Expose address based access without ordinary reference checks.
