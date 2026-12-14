# Xu Memory

Allocation lifetimes ownership borrowing garbage collection and pointers.

## Memory safety without GC

- Feature slug: `memory-safety`
- Support: built in
- Reference: https://github.com/xulang-org/xu#readme

Guarantee spatial and temporal memory safety statically without tracing collection.

## Deterministic destruction

- Feature slug: `deterministic-destruction`
- Support: built in
- Reference: https://github.com/xulang-org/xu#readme

Run destruction logic when an owned value leaves its lifetime.

## Exclusive borrowing

- Feature slug: `exclusive-borrowing`
- Support: built in
- Reference: https://github.com/xulang-org/xu#readme

Require unique access for the duration of a mutable loan.

## Raw pointers

- Feature slug: `raw-pointers`
- Support: built in
- Reference: https://github.com/xulang-org/xu#readme

Expose address based access without ordinary reference checks.

## Shared borrowing

- Feature slug: `shared-borrowing`
- Support: built in
- Reference: https://github.com/xulang-org/xu#readme

Lend read access while preventing conflicting writes.

## Split field borrowing

- Feature slug: `split-field-borrowing`
- Support: built in
- Reference: https://github.com/xulang-org/xu#readme

Borrow disjoint fields of one struct mutably at the same time.

## Unsafe blocks

- Feature slug: `unsafe-blocks`
- Support: built in
- Reference: https://github.com/xulang-org/xu#readme

Mark code allowed to perform operations outside static guarantees.

## Volatile access

- Feature slug: `volatile-access`
- Support: built in
- Reference: https://github.com/xulang-org/xu#readme

Designate accesses requiring implementation defined observable treatment.

## Zero copy slices and spans

- Feature slug: `zero-copy-slices-and-spans`
- Support: built in
- Reference: https://github.com/xulang-org/xu#readme

View contiguous memory buffers with bounds safety and zero copying.
