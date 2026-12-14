# Muro Memory

Allocation lifetimes ownership borrowing garbage collection and pointers.

## Memory safety without GC

- Feature slug: `memory-safety`
- Support: built in

Guarantee spatial and temporal memory safety statically without tracing collection.

## Move semantics

- Feature slug: `move-semantics`
- Support: built in

Transfer a resource through a value operation.

## Automatic reference counting

- Feature slug: `automatic-reference-counting`
- Support: unsupported

Insert retains and releases for object lifetimes.

## Raw pointers

- Feature slug: `raw-pointers`
- Support: unsupported

Expose address based access without ordinary reference checks.

## Tracing collection

- Feature slug: `tracing-collection`
- Support: unsupported

Reclaim objects unreachable from runtime roots.
