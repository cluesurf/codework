# LALRPOP Memory

Allocation lifetimes ownership borrowing garbage collection and pointers.

## Zero copy slices and spans

- Feature slug: `zero-copy-slices-and-spans`
- Support: built in

View contiguous memory buffers with bounds safety and zero copying.

## Memory safety without GC

- Feature slug: `memory-safety`
- Support: unsupported

Guarantee spatial and temporal memory safety statically without tracing collection.

## Exclusive borrowing

- Feature slug: `exclusive-borrowing`
- Support: unsupported

Require unique access for the duration of a mutable loan.

## Lifetime parameters

- Feature slug: `lifetime-parameters`
- Support: unsupported

Express relationships between validity periods in signatures.

## Move semantics

- Feature slug: `move-semantics`
- Support: unsupported

Transfer a resource through a value operation.

## Shared borrowing

- Feature slug: `shared-borrowing`
- Support: unsupported

Lend read access while preventing conflicting writes.

## Tracing collection

- Feature slug: `tracing-collection`
- Support: unsupported

Reclaim objects unreachable from runtime roots.
