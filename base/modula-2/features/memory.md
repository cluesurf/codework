# Modula-2 Memory

Allocation lifetimes ownership borrowing garbage collection and pointers.

## Manual deallocation

- Feature slug: `manual-deallocation`
- Support: built in

Explicitly release allocated storage.

## Raw pointers

- Feature slug: `raw-pointers`
- Support: built in

Expose address based access without ordinary reference checks.

## Unsafe blocks

- Feature slug: `unsafe-blocks`
- Support: workaround

Mark code allowed to perform operations outside static guarantees.

## Memory safety without GC

- Feature slug: `memory-safety`
- Support: unsupported

Guarantee spatial and temporal memory safety statically without tracing collection.

## Tracing collection

- Feature slug: `tracing-collection`
- Support: unsupported

Reclaim objects unreachable from runtime roots.
