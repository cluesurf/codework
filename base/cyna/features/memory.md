# Cyna Memory

Allocation lifetimes ownership borrowing garbage collection and pointers.

## Memory safety without GC

- Feature slug: `memory-safety`
- Support: built in

Guarantee spatial and temporal memory safety statically without tracing collection.

## Mutable value semantics

- Feature slug: `mutable-value-semantics`
- Support: built in
- Reference: https://www.hylo-lang.org/

Provide in-place mutation with local value reasoning and zero hidden aliasing.

## Deterministic destruction

- Feature slug: `deterministic-destruction`
- Support: built in

Run destruction logic when an owned value leaves its lifetime.

## Exclusive borrowing

- Feature slug: `exclusive-borrowing`
- Support: built in

Require unique access for the duration of a mutable loan.

## Move semantics

- Feature slug: `move-semantics`
- Support: built in

Transfer a resource through a value operation.

## Raw pointers

- Feature slug: `raw-pointers`
- Support: built in

Expose address based access without ordinary reference checks.

## Shared borrowing

- Feature slug: `shared-borrowing`
- Support: built in

Lend read access while preventing conflicting writes.

## Unsafe blocks

- Feature slug: `unsafe-blocks`
- Support: built in

Mark code allowed to perform operations outside static guarantees.

## Automatic reference counting

- Feature slug: `automatic-reference-counting`
- Support: unsupported

Insert retains and releases for object lifetimes.

## Tracing collection

- Feature slug: `tracing-collection`
- Support: unsupported

Reclaim objects unreachable from runtime roots.
