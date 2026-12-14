# Vanta Memory

Allocation lifetimes ownership borrowing garbage collection and pointers.

## Memory safety without GC

- Feature slug: `memory-safety`
- Support: built in

Guarantee spatial and temporal memory safety statically without tracing collection.

## Arena and bump allocation

- Feature slug: `arena-and-bump-allocation`
- Support: built in

Allocate many temporary objects linearly and reclaim them together in constant time.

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

## Shared borrowing

- Feature slug: `shared-borrowing`
- Support: built in

Lend read access while preventing conflicting writes.

## Automatic reference counting

- Feature slug: `automatic-reference-counting`
- Support: unsupported

Insert retains and releases for object lifetimes.

## Manual deallocation

- Feature slug: `manual-deallocation`
- Support: unsupported

Explicitly release allocated storage.

## Tracing collection

- Feature slug: `tracing-collection`
- Support: unsupported

Reclaim objects unreachable from runtime roots.
