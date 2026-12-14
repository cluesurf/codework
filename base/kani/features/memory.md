# Kani Memory

Allocation lifetimes ownership borrowing garbage collection and pointers.

## Memory safety without GC

- Feature slug: `memory-safety`
- Support: built in

Guarantee spatial and temporal memory safety statically without tracing collection.

## Non-copyable move only types

- Feature slug: `non-copyable-move-only-types`
- Support: built in

Prevent implicit copying of resource-owning values statically in the type system.

## Partial moves

- Feature slug: `partial-moves`
- Support: built in

Move a field while preserving access to unaffected fields.

## Sendable types

- Feature slug: `sendable-types`
- Support: built in

Restrict which values can cross concurrency boundaries.

## Deterministic destruction

- Feature slug: `deterministic-destruction`
- Support: built in

Run destruction logic when an owned value leaves its lifetime.

## Exclusive borrowing

- Feature slug: `exclusive-borrowing`
- Support: built in

Require unique access for the duration of a mutable loan.

## Lifetime parameters

- Feature slug: `lifetime-parameters`
- Support: built in

Express relationships between validity periods in signatures.

## Move semantics

- Feature slug: `move-semantics`
- Support: built in

Transfer a resource through a value operation.

## Nonlexical lifetimes

- Feature slug: `nonlexical-lifetimes`
- Support: built in

End loans according to control flow and actual uses.

## Pointer arithmetic

- Feature slug: `pointer-arithmetic`
- Support: built in

Advance a pointer by a number of elements.

## Raw pointers

- Feature slug: `raw-pointers`
- Support: built in

Expose address based access without ordinary reference checks.

## Shared borrowing

- Feature slug: `shared-borrowing`
- Support: built in

Lend read access while preventing conflicting writes.

## Split field borrowing

- Feature slug: `split-field-borrowing`
- Support: built in

Borrow disjoint fields of one struct mutably at the same time.

## Unsafe blocks

- Feature slug: `unsafe-blocks`
- Support: built in

Mark code allowed to perform operations outside static guarantees.

## Zero copy slices and spans

- Feature slug: `zero-copy-slices-and-spans`
- Support: built in

View contiguous memory buffers with bounds safety and zero copying.

## Tracing collection

- Feature slug: `tracing-collection`
- Support: unsupported

Reclaim objects unreachable from runtime roots.
