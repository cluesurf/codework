# Austral Memory

Allocation lifetimes ownership borrowing garbage collection and pointers.

## Memory safety without GC

- Feature slug: `memory-safety`
- Support: built in

Guarantee spatial and temporal memory safety statically without tracing collection.

## Non-copyable move only types

- Feature slug: `non-copyable-move-only-types`
- Support: built in

Prevent implicit copying of resource-owning values statically in the type system.

## Region types

- Feature slug: `region-types`
- Support: built in

Track groups of allocations with a shared lifetime.

## Exclusive borrowing

- Feature slug: `exclusive-borrowing`
- Support: built in

Require unique access for the duration of a mutable loan.

## Move semantics

- Feature slug: `move-semantics`
- Support: built in

Transfer a resource through a value operation.

## Shared borrowing

- Feature slug: `shared-borrowing`
- Support: built in

Lend read access while preventing conflicting writes.

## Unsafe blocks

- Feature slug: `unsafe-blocks`
- Support: built in

Mark code allowed to perform operations outside static guarantees.

## Tracing collection

- Feature slug: `tracing-collection`
- Support: unsupported

Reclaim objects unreachable from runtime roots.
