# ACSL Memory

Allocation lifetimes ownership borrowing garbage collection and pointers.

## Explicit uninitialized memory

- Feature slug: `explicit-uninitialized-memory`
- Support: built in

Opt out of initialization deliberately for performance-critical buffers.

## Pointer arithmetic

- Feature slug: `pointer-arithmetic`
- Support: built in

Advance a pointer by a number of elements.

## Raw pointers

- Feature slug: `raw-pointers`
- Support: built in

Expose address based access without ordinary reference checks.

## Volatile access

- Feature slug: `volatile-access`
- Support: built in

Designate accesses requiring implementation defined observable treatment.

## Memory safety without GC

- Feature slug: `memory-safety`
- Support: unsupported

Guarantee spatial and temporal memory safety statically without tracing collection.

## Manual deallocation

- Feature slug: `manual-deallocation`
- Support: unsupported

Explicitly release allocated storage.

## Tracing collection

- Feature slug: `tracing-collection`
- Support: unsupported

Reclaim objects unreachable from runtime roots.
