# XGo Memory

Allocation lifetimes ownership borrowing garbage collection and pointers.

## Concurrent low pause GC

- Feature slug: `concurrent-low-pause-gc`
- Support: built in

Reclaim heap memory concurrently with running mutator threads for sub-millisecond pauses.

## Tracing collection

- Feature slug: `tracing-collection`
- Support: built in

Reclaim objects unreachable from runtime roots.

## Raw pointers

- Feature slug: `raw-pointers`
- Support: workaround

Expose address based access without ordinary reference checks.

## Memory safety without GC

- Feature slug: `memory-safety`
- Support: unsupported

Guarantee spatial and temporal memory safety statically without tracing collection.

## Manual deallocation

- Feature slug: `manual-deallocation`
- Support: unsupported

Explicitly release allocated storage.
