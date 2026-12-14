# Ironwood Memory

Allocation lifetimes ownership borrowing garbage collection and pointers.

## Tracing collection

- Feature slug: `tracing-collection`
- Support: workaround

Reclaim objects unreachable from runtime roots.

## Memory safety without GC

- Feature slug: `memory-safety`
- Support: unsupported

Guarantee spatial and temporal memory safety statically without tracing collection.

## Automatic reference counting

- Feature slug: `automatic-reference-counting`
- Support: unsupported

Insert retains and releases for object lifetimes.

## Concurrent low pause GC

- Feature slug: `concurrent-low-pause-gc`
- Support: unsupported

Reclaim heap memory concurrently with running mutator threads for sub-millisecond pauses.

## Manual deallocation

- Feature slug: `manual-deallocation`
- Support: unsupported

Explicitly release allocated storage.

## Raw pointers

- Feature slug: `raw-pointers`
- Support: unsupported

Expose address based access without ordinary reference checks.
