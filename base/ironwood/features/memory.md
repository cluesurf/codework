# Ironwood Memory

Allocation lifetimes ownership borrowing garbage collection and pointers.

## Memory safety without GC

- Feature slug: `memory-safety`
- Support: built in
- Reference: https://github.com/ironwood-lang/ironwood#readme

Guarantee spatial and temporal memory safety statically without tracing collection.

## Tracing collection

- Feature slug: `tracing-collection`
- Support: workaround
- Reference: https://github.com/ironwood-lang/ironwood#readme

Reclaim objects unreachable from runtime roots.

## Concurrent low pause GC

- Feature slug: `concurrent-low-pause-gc`
- Support: unsupported
- Reference: https://github.com/ironwood-lang/ironwood#readme

Reclaim heap memory concurrently with running mutator threads for sub-millisecond pauses.

## Raw pointers

- Feature slug: `raw-pointers`
- Support: unsupported
- Reference: https://github.com/ironwood-lang/ironwood#readme

Expose address based access without ordinary reference checks.
