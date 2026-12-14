# Mojo Memory

Allocation lifetimes ownership borrowing garbage collection and pointers.

## Memory safety without GC

- Feature slug: `memory-safety`
- Support: built in
- Reference: https://docs.modular.com/mojo/manual/

Guarantee spatial and temporal memory safety statically without tracing collection.

## Non-copyable move only types

- Feature slug: `non-copyable-move-only-types`
- Support: built in

Prevent implicit copying of resource-owning values statically in the type system.

## Move semantics

- Feature slug: `move-semantics`
- Support: built in

Transfer a resource through a value operation.
