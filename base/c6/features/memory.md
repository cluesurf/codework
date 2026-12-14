# c6 Memory

Allocation lifetimes ownership borrowing garbage collection and pointers.

## Automatic reference counting

- Feature slug: `automatic-reference-counting`
- Support: built in

Insert retains and releases for object lifetimes.

## Manual deallocation

- Feature slug: `manual-deallocation`
- Support: built in

Explicitly release allocated storage.

## Pointer arithmetic

- Feature slug: `pointer-arithmetic`
- Support: built in

Advance a pointer by a number of elements.

## Raw pointers

- Feature slug: `raw-pointers`
- Support: built in

Expose address based access without ordinary reference checks.

## Zero copy slices and spans

- Feature slug: `zero-copy-slices-and-spans`
- Support: built in

View contiguous memory buffers with bounds safety and zero copying.

## Memory safety without GC

- Feature slug: `memory-safety`
- Support: workaround

Guarantee spatial and temporal memory safety statically without tracing collection.

## Tracing collection

- Feature slug: `tracing-collection`
- Support: unsupported

Reclaim objects unreachable from runtime roots.
