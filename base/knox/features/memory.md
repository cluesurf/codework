# Knox Memory

Allocation lifetimes ownership borrowing garbage collection and pointers.

## Memory safety without GC

- Feature slug: `memory-safety`
- Support: workaround

Guarantee spatial and temporal memory safety statically without tracing collection.

## Exclusive borrowing

- Feature slug: `exclusive-borrowing`
- Support: workaround

Require unique access for the duration of a mutable loan.

## Shared borrowing

- Feature slug: `shared-borrowing`
- Support: workaround

Lend read access while preventing conflicting writes.

## Manual deallocation

- Feature slug: `manual-deallocation`
- Support: unsupported

Explicitly release allocated storage.

## Tracing collection

- Feature slug: `tracing-collection`
- Support: unsupported

Reclaim objects unreachable from runtime roots.
