# Violette Memory

Allocation lifetimes ownership borrowing garbage collection and pointers.

## Manual deallocation

- Feature slug: `manual-deallocation`
- Support: built in

Explicitly release allocated storage.

## Zero initialization by default

- Feature slug: `zero-initialization-by-default`
- Support: built in

Initialize every variable to a deterministic zero value unless explicitly assigned.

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
