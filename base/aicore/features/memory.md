# AICore Memory

Allocation lifetimes ownership borrowing garbage collection and pointers.

## Move semantics

- Feature slug: `move-semantics`
- Support: built in

Transfer a resource through a value operation.

## Memory safety without GC

- Feature slug: `memory-safety`
- Support: workaround

Guarantee spatial and temporal memory safety statically without tracing collection.

## Automatic reference counting

- Feature slug: `automatic-reference-counting`
- Support: unsupported

Insert retains and releases for object lifetimes.

## Tracing collection

- Feature slug: `tracing-collection`
- Support: unsupported

Reclaim objects unreachable from runtime roots.
