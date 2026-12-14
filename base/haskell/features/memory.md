# Haskell Memory

Allocation lifetimes ownership borrowing garbage collection and pointers.

## Pointer arithmetic

- Feature slug: `pointer-arithmetic`
- Support: built in

Advance a pointer by a number of elements.

## Tracing collection

- Feature slug: `tracing-collection`
- Support: built in

Reclaim objects unreachable from runtime roots.

## Raw pointers

- Feature slug: `raw-pointers`
- Support: library

Expose address based access without ordinary reference checks.

## Zero copy slices and spans

- Feature slug: `zero-copy-slices-and-spans`
- Support: library

View contiguous memory buffers with bounds safety and zero copying.

## Unsafe blocks

- Feature slug: `unsafe-blocks`
- Support: workaround

Mark code allowed to perform operations outside static guarantees.

## Memory safety without GC

- Feature slug: `memory-safety`
- Support: unsupported

Guarantee spatial and temporal memory safety statically without tracing collection.
